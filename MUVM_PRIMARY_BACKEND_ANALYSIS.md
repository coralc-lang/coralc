# MuVM Primary Backend Analysis

## Overview

The muvm primary backend is a full-featured code generation backend with register allocation, instruction selection, and optimization. Currently supports x86_64 on Linux and Windows.

### Architecture

**Primary Backend Components**:
- `base/`: IR types, ops, metadata, intrinsics
- `target/primary/`: Target-specific codegen
- `passes/`: 60+ optimization passes (scalar_evolution, simd_vec, slp_vec, inline, etc.)
- `regalloc/`: Graph-based and linear-scan register allocators
- `assembly/`: x86/ARM64/WASM assemblers and encoders
- `linker/`: ELF/COFF/Mach-O linkers for x86/ARM64

### Primary Targets

1. **x86_64 Linux** (`lib/muvm/target/primary/x86_64/_linux/`)
   - SystemV ABI (rdi, rsi, rdx, rcx, r8, r9 + xmm0-7)
   - 19 files covering full backend
   - ~13k lines of code

2. **x86_64 Windows** (`lib/muvm/target/primary/x86_64/_windows/`)
   - Win64 ABI (rcx, rdx, r8, r9 + xmm0-3, 32B shadow space)
   - 19 files, parallel implementation to Linux
   - Has improved parallel-copy call sequence (fixes B1 from review)

## Critical Issues Worth Patching (Priority Order)

Based on `PRIMARY_BACKEND_REVIEW.md`, these are correctness bugs and ABI gaps compared to LLVM.

### High Priority (Correctness Bugs)

#### A1. Div/Rem/MulHi clobber RAX:RDX without regalloc protection

**Issue**: `iselDivRem` unconditionally writes rax/rdx with no protection from regalloc. `regs::ALLOC_ORDER` hands out RAX, RCX, RDX to ordinary vregs, and nothing in `runRegAlloc` treats div/mulhi as clobbers. Any vreg colored rax/rdx live across an sdiv/udiv/*rem/mulhi is silently destroyed.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_int.crl:399-413`

**Fix**: Model div/mulhi as real def/clobber in liveness analysis. The same class of bug affects `iselAtomicRmw` which clobbers rax/rcx/rdx/r8 but is covered because atomics are treated as call barriers.

**Impact**: Silent corruption of values likely the "not capping" class of bug you're feeling.

---

#### A2. Narrow ints compare at 32 bits

**Issue**: `emitCmpPair` uses `regW(w)` → 32-bit `cmp` for `w<=32`. ALU ops run at 32 bits too, so an i8 `add` leaves carry bits in bits 8–31 (e.g. `0xFF+0xFF → 0x1FE`). `icmp i8` then compares 32 bits and disagrees with LLVM's `cmpb`. Same for `iselMinMax`, `iselSelect`'s `test`, and `iselCondBr`'s generic `test`.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_int.crl:283`

**Fix**: Either emit width-correct `cmp`/`test` (`emitRegExact` already exists) or canonicalize narrow values. Right now it's neither.

**Impact**: Wrong results for i8/i16 comparisons in many contexts.

---

#### A3. Sdiv/Srem on i8/i16 sign-extend nothing

**Issue**: `iselDivRem` always emits `cltd`+`idivl` at `regW`. For i8/i16 the operands are whatever the producers left (loads use `movzbl`/`movzwl` = zero-extended), so `-5 / 2` computes `251 / 2`. LLVM emits `divb`/`cwtl`-style width-correct sequences.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_int.crl:399-413`

**Fix**: Add width-correct sequences for narrow signed division.

**Impact**: Incorrect signed division results for i8/i16.

---

#### A4. SiToFp/UiToFp don't extend narrow/unsigned sources correctly

**Issue**: `iselFCast` loads the int operand and emits one `cvtsi2ss/sd` at the source width-or-32. For i8/i16 signed sources the value may be zero-extended in its home → `sitofp i8 -1` yields `255.0`. For `UiToFp` with `sw<=32` it emits signed `cvtsi2sX %r32` → `uitofp i32` is wrong for ≥2³¹ (the `>>1` trick is only applied for `sw>32`).

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_float.crl:384,409`

**Fix**: Add dedicated sequences for all cases (like LLVM does).

**Impact**: Incorrect float conversion for narrow ints and unsigned ints > 2³¹.

---

#### A5. Fma lowers to mul+add (two roundings)

**Issue**: `iselFma` emits `mulss/mulsd` then `addss/addsd`. `passes/idiom.crl:71` creates `Fma` from `fadd(fmul(x,y),z)`, i.e. the IR means the fused op — this backend silently changes results. LLVM emits `vfmadd` (or a libcall) — never an unfused pair.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_float.crl:142-208`

**Fix**: Decide what `Fma` means. If fused, you need an actual FMA lowering strategy (vfmadd or libcall).

**Impact**: Incorrect floating-point results due to double rounding.

---

#### A6. Phi parallel copies overflow → silently dropped

**Issue**: `emitPhiCopiesFor` has only two gpr scratches (r10/r11) and one xmm scratch (xmm15). On a third simultaneous cycle it prints `# phi cycle overflow` and marks everything done — copies are skipped, producing wrong values with no diagnostic. Same 256-entry cap on copies per edge truncates silently.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_term.crl:586,613`

**Fix**: Resolve arbitrary cycles via stack slots (like LLVM does).

**Impact**: Silent wrong-code paths for complex phi cycles.

---

#### A7. Fence and other unimplemented opcodes emit a comment and keep going

**Issue**: `emitInst` default → `emitUnimplemented` writes `# isel: unimplemented opcode X` into the asm and returns false; the driver just continues. `IrOpcode::Fence` isn't even dispatched — memory ordering is silently dropped.

**Location**: `lib/muvm/target/primary/x86_64/_linux/emit.crl:993-999`

**Fix**: At minimum emit `ud2` for unimplemented opcodes to fail loudly. `Fence` should emit `mfence`/`lock orq`.

**Impact**: Silent miscompilation for concurrency/atomic code.

---

#### A8. AtomicLoad/AtomicStore routed through plain iselLoad/iselStore

**Issue**: They participate in the emit-level load-CSE and store→load forwarding tables, so an atomic load can be replaced by a value forwarded from an earlier *non-atomic* load — illegal under the memory model. They also don't get `memClear` semantics on the atomic side.

**Location**: `lib/muvm/target/primary/x86_64/_linux/emit.crl:89-90`

**Fix**: Exclude atomic loads from CSE tables; add proper memory barriers.

**Impact**: Violation of memory model, incorrect atomic semantics.

---

#### A9. iselAtomicRmw width comes from a type-confused pointer

**Issue**: `_aw(inst, (IrValue*)inst->base.type)` casts an `IrType*` to `IrValue*` and reads `->type`/`->width` off the wrong struct — width is whatever happens to be at that offset, or falls back unpredictably.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_atomic.crl:51`

**Fix**: Fix the type confusion; use correct width source.

**Impact**: Wrong operand suffix possible, unpredictable behavior.

---

#### A10. Stack-arg phi/arg-move cycle edge case

**Issue**: In `emitArgMoves`' cycle breaker, if the first cycle member is a *stack* arg (`srcK==2`), it's saved via `movq %eax,%r10` and finished as a gpr copy — the stack slot is never read.

**Location**: `lib/muvm/target/primary/x86_64/_linux/emit.crl:490,503`

**Fix**: Handle stack-arg cycle members correctly.

**Impact**: Rare but real miscompile for specific phi cycles.

---

### Medium Priority (ABI/Performance Gaps vs SysV)

#### B1. The non-direct call path is maximally naive (Linux only)

**Issue**: Any call with ≥1 xmm arg sends *every* arg — including all integer register args — through stack temporaries: `loadToReg→r10`, `movq %r10,off(%rsp)`, then `movq off(%rsp),%rdi`… LLVM does an in-register parallel copy. This is the single biggest "we emit naively" item.

**Location**: `lib/muvm/target/primary/x86_64/_linux/calls.crl:439-525`

**Fix**: Implement in-register parallel copy like the Windows backend already has.

**Impact**: Significant performance penalty for calls with SSE args.

**Note**: Windows backend already has this fixed with proper parallel-copy implementation.

---

#### B2. 8-byte stride for SSE/stack args breaks >8-byte values

**Issue**: Outgoing SSE args and stack args use `(nStack+ti)*8` / `dstI*8` slots, and a `sz>8` arg emits `movups` = 16 bytes into an 8-byte-strided slot → overwrites the neighboring arg. Incoming stack args have the same 8-byte stride.

**Location**: `lib/muvm/target/primary/x86_64/_linux/calls.crl:287-297,445`

**Fix**: Allocate eightbytes properly (Windows `argStackFootprint` already rounds to 16 for >8B).

**Impact**: 16-byte vector arg/param corrupts its neighbor.

---

#### B3. Vectors are unconditionally ArgClass::SSE / xmm0 return

**Issue**: Anything >16B (AVX2 32B, AVX-512 64B — and `hostfeat` explicitly enables those widths) should be MEMORY class on the stack per the ABI; here it goes in an xmm reg / xmm0. Also `typeIsSse` returns true for `Vector` regardless of width.

**Location**: `lib/muvm/target/primary/x86_64/_linux/linux.crl:33-37,45`

**Fix**: Add width check in `classifyArg`; return MEMORY for >16B vectors.

**Impact**: ABI violation for wide vectors.

---

#### B4. Aggregate returns assume rax:rdx always

**Issue**: `iselRet`/`emitCallResult` return ≤16B aggregates as an integer pair. SysV classifies each eightbyte INTEGER/SSE independently — `{double,double}` must come back in `xmm0:xmm1`, `{i32,i32}` in `rax`.

**Location**: `lib/muvm/target/primary/x86_64/_linux/isel_term.crl:408-423`, `calls.crl:195-205`

**Fix**: Implement per-eightbyte classification, MERGE, SSEUP handling.

**Impact**: ABI mismatch for aggregate returns with floating-point members.

---

#### B5. No MEMORY/X87/COMPLEX_X87 classes at all

**Issue**: `classifyArg` never returns `MEMORY` — aggregates are always passed as pointers. Internally consistent, but it's a custom ABI, not SysV — worth stating plainly since it caps interop.

**Location**: `lib/muvm/target/primary/x86_64/_linux/linux.crl:49-52`

**Fix**: Implement full SysV classification with MEMORY class.

**Impact**: Limits interoperability with native code.

---

#### B6. Tail calls

**Issue**: `sib` requires `nStack==0` and identical return type — reasonable v1, but `musttail` with stack args silently degrades to a normal call (correct, but `musttail` semantics broken — LLVM errors or handles it).

**Location**: `lib/muvm/target/primary/x86_64/_linux/calls.crl:317-319`

**Fix**: Implement proper musttail error handling.

**Impact**: Incorrect musttail semantics when stack args present.

---

### Low Priority (Naive Emissions vs LLVM - Correct but Sloppy)

#### C1. mul by non-{2,3,5,9} const → imul $imm always
LLVM uses `shl` for powers of two and `lea` scale forms. No `shl`-for-`*2^k` anywhere.

#### C3. Division/remainder by a constant → always a real div/idiv
LLVM's biggest int win is reciprocal-multiply (`x/10` → `mulhi`+shifts). Nothing here.

#### C4. rep movsb byte-wise for aggregate copy/return
8× slower than `rep movsq`; LLVM emits `movsq` or a `memcpy` call for large objects.

#### C5. Every scalar float constant materializes as movq $bits,%r10; movq %r10,%xmm
LLVM uses one `movsd .LCPI(%rip)`. Burns `r10` and can't fold into a mem operand.

#### C6. xmm↔xmm moves always movaps even for scalar movss/movsd domains
Harmless, just non-idiomatic.

#### C7. Block layout is a single greedy trace
No machine-block-placement, no branch-probability, no loop rotation awareness beyond "backward edge wins".

#### C8. No shrink-wrapping
Prologue is always at entry even when only one path needs the frame.

#### C9. shl $0/add $0-class no-ops mostly filtered but shl $0 still emits
cmp $0 → test is done (nice).

#### C10. Caps that silently degrade
- Switch jump table only when `span<=256 && span<=ncases*8`
- Call args >32 → comment + skipped call
- Inline asm >24 operands → ud2
- mem-CSE table 32 entries/block

#### C11. popcnt/lzcnt/tzcnt emitted unconditionally
Baseline x86-64 doesn't guarantee POPCNT (Nehalem+) or BMI `lzcnt`/`tzcnt` — LLVM guards these behind features and emits `rep bsf` fallbacks. `hostfeat` only tracks AVX bits.

#### C12. String constants never merged/deduplicated
Each gets its own `.Lstr_N`. LLVM merges.

---

## Windows Backend Smoothing Opportunities

The Windows backend is already improved over Linux in some areas (parallel-copy call sequence), but needs work:

### 1. Missing Primary ARM64 Backend

**Issue**: Only fast ARM64 backend exists; no primary ARM64 backend with regalloc.

**Extension**: Add `lib/muvm/target/primary/arm64/` following x86_64 structure with:
- `_linux/` and `_windows/` subdirectories
- Full register allocation
- Instruction selection
- Prologue/epilogue with proper callee-saved handling

**Reference**: TODO.md mentions: "arm64: emit .pdata/.xdata unwind info for Windows (currently SEH cannot unwind through fast-backend frames)"

---

### 2. Win64 ABI Gaps

**Issue**: `classifyArg` never returns MEMORY (aggregates always pointers). Missing X87/COMPLEX_X87 classes.

**Fix**: Implement full Win64 classification per Microsoft spec:
- MEMORY class for >16B aggregates
- Proper eightbyte classification
- X87/COMPLEX_X87 for long double

**Location**: `lib/muvm/target/primary/x86_64/_windows/windows.crl:40-55`

---

### 3. Shadow Space Handling

**Issue**: Shadow space (32B) is allocated but not fully validated. Varargs AL register handling exists but needs testing.

**Extension**: Add Win64-specific varargs test suite to verify:
- AL register correctly counts vector registers
- Shadow space is always allocated (even for 0-arg calls)
- Float args duplicated in GPRs for varargs

---

### 4. Callee-Saved Register Differences

**Issue**: Win64: RDI, RSI, XMM6-15 are callee-saved (vs SysV: RBX, RBP, R12-15). Prologue/epilogue should track these differences.

**Audit**: Verify `prologue.crl` handles Win64 callee-saved correctly:
- Save RDI, RSI on entry (if used)
- Save XMM6-15 on entry (if used)
- Restore on exit

**Location**: `lib/muvm/target/primary/x86_64/_windows/prologue.crl`

---

### 5. Exception Handling

**Issue**: No .pdata/.xdata unwind info emission for Windows. SEH cannot unwind through frames.

**Extension**: Add Windows unwind table generation:
- Generate .pdata (function table entries)
- Generate .xdata (exception information)
- Handle prologue/epilogue opcodes

**Reference**: LLVM's X86UnwindInfo.h, Microsoft PE/COFF spec

---

### 6. Comparison with Linux Backend

**Windows Backend Advantages**:
- Already has parallel-copy call sequence (fixes B1)
- Proper argStackFootprint with 16-byte rounding (fixes B2)
- Cycle-breaking in calls.crl is more robust

**Windows Backend Gaps**:
- Same correctness bugs as Linux (A1-A10)
- Needs Win64-specific classification work
- Missing unwind info
- Less tested than Linux

---

## Extension Opportunities

### 1. Additional Architectures

**RISC-V**: Growing popularity, clean ISA
- Add `lib/muvm/target/primary/riscv64/`
- ABI: Linux (LP64) with 8 arg registers (a0-a7)
- Simpler instruction encoding than x86

**PowerPC**: Legacy systems support
- Add `lib/muvm/target/primary/powerpc64/`
- ELFv2 ABI for little-endian

**LoongArch**: Chinese architecture, growing ecosystem
- Add `lib/muvm/target/primary/loongarch64/`
- LP64 ABI

---

### 2. Optimizer Enhancements

From TODO.md (unported passes):

**loop_distribute**: Separate loop bodies for vectorization
- Split loops with independent body statements
- Enables more vectorization opportunities

**loop_interchange**: Swap nested loops for cache locality
- Reorder nested loops for better cache access patterns
- Requires dependence analysis

**Safety**: Audit CFG-mutating passes for parallel-edge hazards
- jump_thread, branchprop, licm, loop_cse, sccp, gvn, mem2reg, ipa_cp
- Run verify-each over full corpus

---

### 3. Register Allocation Improvements

Graph regalloc exists but could be enhanced:

**Spill cost modeling**
- Current: simple spill slots
- Enhancement: Frequency-based spill costs, loop depth

**Live range splitting**
- Split live ranges at block boundaries
- Reduce register pressure

**Rematerialization**
- Re-compute values instead of spilling
- For constants, cheap computations

**Linear scan alternative for O0/O1**
- Faster compilation time
- Lower code quality but acceptable for debug builds

---

### 4. Machine-Specific Optimizations

**Block layout**
- Currently: single greedy trace
- Enhancement: machine block placement, branch probability awareness, loop rotation

**Shrink-wrapping**
- Currently: prologue always at entry
- Enhancement: move prologue to only paths needing frame

**Instruction scheduling**
- For in-order cores (ARM, older x86)
- Reorder instructions to hide latency

**Machine-level DCE**
- Remove dead machine instructions after regalloc
- Clean up after spill code

---

### 5. Assembly/Linker Enhancements

**DWARF debug info**
- Currently: minimal line info only
- Enhancement: full DWARF 5 support
  - Type information
  - Variable locations
  - Inlining information

**LTO (Link-Time Optimization)**
- Merge IR across translation units
- Run optimizer on whole program
- Requires bitcode serialization

**Profile-guided optimization (PGO)**
- Collect runtime profiles
- Use profile data for optimization decisions
- Branch probabilities, hot/cold code paths

---

### 6. Fast Math Support

TODO.md: "fastmath/reassoc attribute → unlocks float reductions in simd_vec"

**Implementation**:
- Add function attributes: `fast`, `nnan`, `ninf`, `nsz`, `arcp`, `contract`, `afn`, `reassoc`
- Gate unsafe FP transforms on these flags
- Implement reciprocal-multiply for division

---

## LLVM Target Documentation Insights

From LLVM docs, key differences to address:

### Calling Conventions
- LLVM has 20+ conventions (ccc, fastcc, cc0-ccN, etc.)
- muvm has 3 (C, fast, Win64)
- Consider adding more for specific use cases

### Target Description
- LLVM uses TableGen for target description
- muvm uses hand-written tables
- Consider TableGen-like approach for maintainability

### Instruction Selection
- LLVM uses DAG-based instruction selection
- muvm uses pattern matching
- Both valid; DAG scales better for complex ISAs

### Register Allocation
- LLVM has greedy/linear/priority allocators
- muvm has graph/linear allocators
- Consider adding priority allocator

### LLVM Features to Consider:
- **MachineSSA**: Virtual registers before regalloc
- **MachineInstr**: Generic instruction representation
- **TargetInstrInfo**: Target-specific instruction properties
- **TargetRegisterInfo**: Register class/hierarchy info
- **MachineFunctionPass**: Pass framework at machine level

---

## Recommended Action Plan

### Phase 1: Fix Correctness Bugs (Critical)

1. **Fix A1** (div/rdx clobber) - highest impact
   - Model div/mulhi as real def/clobber in liveness
   - Mark rax/rdx as implicitly clobbered in regalloc

2. **Fix A2/A3/A4** (narrow int issues)
   - Emit width-correct cmp/test
   - Add sign-extension for narrow signed division
   - Fix SiToFp/UiToFp for narrow/unsigned sources

3. **Fix A7** (unimplemented opcodes → ud2)
   - Emit ud2 instead of comment
   - Implement Fence (mfence/lock orq)

4. **Port Windows parallel-copy to Linux** (B1)
   - Copy parallel-copy implementation from Windows calls.crl
   - Test with SSE-heavy workloads

### Phase 2: Fix ABI/Performance (High)

5. **Fix B2** (8-byte stride)
   - Use argStackFootprint for proper eightbyte allocation
   - Already implemented in Windows backend

6. **Fix B3** (vector width classification)
   - Add width check in classifyArg
   - Return MEMORY for >16B vectors

7. **Add proper MEMORY class to both ABIs** (B5)
   - Implement full SysV/Win64 classification
   - Test aggregate passing/return

8. **Fix phi copy overflow** (A6)
   - Resolve arbitrary cycles via stack slots
   - Remove 256-entry cap or make it dynamic

### Phase 3: Windows Smoothing (Medium)

9. **Add unwind info for Windows** (.pdata/.xdata)
   - Generate function table entries
   - Generate exception information
   - Test with exception handling

10. **Implement full Win64 classification**
    - Add MEMORY class for >16B aggregates
    - Add X87/COMPLEX_X87 support
    - Verify against MSVC behavior

11. **Add Win64 varargs test suite**
    - Test AL register handling
    - Test shadow space allocation
    - Test float arg duplication in GPRs

12. **Verify callee-saved register handling**
    - Audit prologue.crl for Win64
    - Test RDI, RSI, XMM6-15 saving/restoring

### Phase 4: Extensions (Long-term)

13. **Add primary ARM64 backend**
    - Follow x86_64 structure
    - Implement AAPCS64 and Win64 ARM64 ABIs
    - Add unwind info

14. **Add RISC-V target**
    - Start with RV64GC
    - Implement LP64 ABI
    - Test on hardware/QEMU

15. **Implement loop_distribute/loop_interchange**
    - Port from wallvm or write from scratch
    - Add dependence analysis
    - Test with nested loops

16. **Add DWARF debug info**
    - Implement DWARF 5 emission
    - Add type information
    - Test with GDB

17. **Add PGO infrastructure**
    - Instrument for profile collection
    - Parse profile data
    - Use in optimization passes

---

## Testing Strategy

### Before Patching

1. **Add test cases for each bug** from PRIMARY_BACKEND_REVIEW.md
   - Create `lib/muvm/test/cases/bugs/` directory
   - One test per bug (A1-A10, B1-B6)
   - Test both O0 and O3

2. **Run isolated pass testing**
   - Use `muvm_tool --only <pass>` for single-pass verification
   - Verify each optimization pass independently
   - Catch regressions early

3. **Use existing fixtures**
   - Leverage `lib/muvm/test/` infrastructure
   - Add to existing test suites
   - Run full test suite before/after patches

4. **Verify optimization levels**
   - Test at O0 (debug)
   - Test at O2 (default)
   - Test at O3 (aggressive)
   - Ensure no regressions

### Continuous Testing

5. **Run verify-each**
   - Enable verification between passes
   - Catch IR corruption early
   - Already mentioned in TODO.md

6. **Cross-platform testing**
   - Test on Linux x86_64
   - Test on Windows x86_64
   - Test on ARM64 (when backend exists)

7. **Regression testing**
   - Create golden output files
   - Compare before/after each patch
   - Automate with CI

---

## Code Statistics

### Primary Backend Size

- **x86_64 Linux**: ~13k lines across 19 files
- **x86_64 Windows**: ~13k lines across 19 files
- **Total primary backend**: ~26k lines

### Pass Suite

- **60+ optimization passes** in `lib/muvm/passes/`
- **Key passes**: scalar_evolution, simd_vec, slp_vec, inline, loop_canon, loop_unswitch, etc.
- **Total**: ~500k lines of optimization code

### Register Allocation

- **Graph allocator**: 554 lines in `lib/muvm/regalloc/graph.crl`
- **Linear scan**: 376 lines in `lib/muvm/regalloc/linscan.crl`
- Both use interference graph coloring

### Assembly/Linker

- **x86 encoder**: 3443 lines in `lib/muvm/assembly/x86/x86_64.crl`
- **ARM64 encoder**: ~3k lines
- **Linker**: ~1000 lines in `lib/muvm/linker/x86/link.crl`
- Supports ELF, COFF, Mach-O

---

## References

### Internal Documentation
- `PRIMARY_BACKEND_REVIEW.md` - Detailed Linux backend vs LLVM comparison
- `TODO.md` - Roadmap and known issues
- `CODEGEN_GAPS.md` - Code generation gaps and unsupported constructs

### External Documentation
- [LLVM Target-Independent Code Generator](https://llvm.org/docs/CodeGenerator.html)
- [Writing an LLVM Backend](https://rocmdocs.amd.com/projects/llvm-project/en/latest/LLVM/llvm/html/WritingAnLLVMBackend.html)
- [LLVM Language Reference - Calling Conventions](https://llvm.org/docs/LangRef.html)
- [Microsoft x64 Calling Convention](https://learn.microsoft.com/en-us/cpp/build/x64-calling-convention)
- [System V AMD64 ABI](https://gitlab.com/x86-psABIs/x86-64-ABI)

### LLVM Source
- `llvm/include/llvm/IR/CallingConv.h` - Calling convention definitions
- `llvm/lib/Target/X86/` - X86 backend implementation
- `llvm/lib/CodeGen/` - Target-independent code generation

---

## Conclusion

The muvm primary backend is sophisticated with full register allocation, 60+ optimization passes, and proper x86_64 ABI support for both Linux and Windows. The Windows backend is actually ahead of Linux in call handling (parallel-copy), but both need correctness fixes before further optimization work.

The highest priority is fixing the correctness bugs (A1-A10) that can cause silent miscompilation. After that, ABI gaps (B1-B6) should be addressed for proper interoperability. Windows-specific smoothing (unwind info, full classification) and new architecture support are medium-term goals.

The backend is already close to LLVM in many areas but needs careful patching to reach parity in correctness and ABI compliance.
