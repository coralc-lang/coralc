# Primary backend (Linux x64) vs LLVM — review

Scope: `lib/muvm/target/primary/x86_64/_linux/*.crl` (~13k lines) plus shared
`lib/muvm/regalloc/{graph,linscan}.crl`, compared one-to-one against what LLVM
does for the same IR.

## A. Correctness bugs (LLVM gets these right)

### A1. `div`/`rem`/`mulhi` clobber `%rax:%rdx` with zero regalloc protection.

`iselDivRem` unconditionally writes `rax`/`rdx` (`loadToReg(a→RAX)`,
`cqo`/`xor edx`, `idiv`), and `iselMulHi` writes `rax:rdx` too.
`regs::ALLOC_ORDER` hands out `RAX`, `RCX`, `RDX` to ordinary vregs
(`regs.crl:52`), and nothing in `runRegAlloc` treats div/mulhi as clobbers —
`rdxPos` is only consulted for the arg/ret coalescing check
(`regalloc.crl:653`), not for liveness. Any vreg colored `rax`/`rdx` live
across an `sdiv`/`udiv`/`*rem`/`mulhi` is silently destroyed. LLVM models
this as a real def/clobber. Same class: `iselAtomicRmw` clobbers
`rax/rcx/rdx/r8`, which *is* covered because atomics are treated as call
barriers — div is not.

### A2. Narrow ints compare at 32 bits — `icmp`/`cmp`, `min`/`max`, `select`, `switch` chain all wrong for i8/i16.

`emitCmpPair` uses `regW(w)` → 32-bit `cmp` for `w<=32` (`isel_int.crl:283`).
ALU ops run at 32 bits too, so an i8 `add` leaves carry bits in bits 8–31
(e.g. `0xFF+0xFF → 0x1FE`). `icmp i8` then compares 32 bits and disagrees
with LLVM's `cmpb`. Same for `iselMinMax` (`isel_int.crl:767`),
`iselSelect`'s `test` (`:451`), and `iselCondBr`'s generic `test`
(`isel_term.crl:180`). Either emit width-correct `cmp`/`test`
(`emitRegExact` already exists) or canonicalize narrow values — right now
it's neither.

### A3. `sdiv`/`srem` on i8/i16 sign-extend nothing.

`iselDivRem` always emits `cltd`+`idivl` at `regW` (`isel_int.crl:399-413`).
For i8/i16 the operands are whatever the producers left (loads use
`movzbl`/`movzwl` = zero-extended), so `-5 / 2` computes `251 / 2`. LLVM
emits `divb`/`cwtl`-style width-correct sequences. (`udiv`/`urem` i8/i16
happen to work only because operands are zero-extended and quotients fit.)

### A4. `SiToFp`/`UiToFp` don't extend narrow/unsigned sources correctly.

`iselFCast` loads the int operand and emits one `cvtsi2ss/sd` at the source
width-or-32 (`isel_float.crl:384,409`). For i8/i16 signed sources the value
may be zero-extended in its home → `sitofp i8 -1` yields `255.0`. For
`UiToFp` with `sw<=32` it emits signed `cvtsi2sX %r32` → `uitofp i32` is
wrong for ≥2³¹ (the `>>1` trick is only applied for `sw>32`, `:385`). LLVM
has dedicated sequences for all of these.

### A5. `Fma` lowers to `mul`+`add` — two roundings.

`iselFma` emits `mulss/mulsd` then `addss/addsd` (`isel_float.crl:142-208`).
`passes/idiom.crl:71` creates `Fma` from `fadd(fmul(x,y),z)`, i.e. the IR
means the fused op — this backend silently changes results. LLVM emits
`vfmadd` (or a libcall) — never an unfused pair.

### A6. Phi parallel copies overflow → silently dropped.

`emitPhiCopiesFor` has only two gpr scratches (`r10`/`r11`) and one xmm
scratch (`xmm15`). On a third simultaneous cycle it prints
`# phi cycle overflow` and marks everything done (`isel_term.crl:586,613`)
— copies are skipped, producing wrong values with no diagnostic. Same
256-entry cap on copies per edge (`isel_term.crl:496`) truncates
silently. LLVM resolves arbitrary cycles via stack slots.

### A7. Fence and other unimplemented opcodes emit a comment and keep going.

`emitInst` default → `emitUnimplemented` writes
`# isel: unimplemented opcode X` into the asm and returns false; the
driver just continues (`emit.crl:993-999`). `IrOpcode::Fence` isn't even
dispatched — memory ordering is silently dropped. LLVM would emit
`mfence`/`lock orq`. At minimum these should `ud2`.

### A8. `AtomicLoad`/`AtomicStore` routed through plain `iselLoad`/`iselStore`.

`emit.crl:89-90`. They participate in the emit-level load-CSE and
store→load forwarding tables (`isel_mem.crl:69-78`), so an atomic load can
be replaced by a value forwarded from an earlier *non-atomic* load —
illegal under the memory model. They also don't get `memClear` semantics
on the atomic side.

### A9. `iselAtomicRmw` width comes from a type-confused pointer.

`_aw(inst, (IrValue*)inst->base.type)` (`isel_atomic.crl:51`) casts an
`IrType*` to `IrValue*` and reads `->type`/`->width` off the wrong struct —
width is whatever happens to be at that offset, or falls back
unpredictably → wrong operand suffix possible.

### A10. Stack-arg phi/arg-move cycle edge case.

In `emitArgMoves`' cycle breaker, if the first cycle member is a *stack*
arg (`srcK==2`), it's saved via `movq %eax,%r10` and finished as a gpr copy
(`emit.crl:490,503`) — the stack slot is never read. Rare (needs a
reg-cycle whose head is a stack arg) but a real miscompile.

## B. ABI / calling-convention gaps vs SysV (LLVM implements the full classification)

### B1. The non-direct call path is maximally naive.

Any call with ≥1 xmm arg sends *every* arg — including all integer register
args — through stack temporaries: `loadToReg→r10`, `movq %r10,off(%rsp)`,
then `movq off(%rsp),%rdi`… (`calls.crl:439-525`). LLVM does an in-register
parallel copy. This is the single biggest "we emit naively" item.

### B2. 8-byte stride for SSE/stack args breaks >8-byte values.

Outgoing SSE args and stack args use `(nStack+ti)*8` / `dstI*8` slots
(`calls.crl:287-297,445`), and a `sz>8` arg emits `movups` = 16 bytes into
an 8-byte-strided slot → overwrites the neighboring arg. Incoming stack
args have the same 8-byte stride (`emit.crl:388-393`). A 16-byte vector
arg/param corrupts its neighbor. LLVM allocates eightbytes properly.

### B3. Vectors are unconditionally `ArgClass::SSE` / xmm0 return.

`linux.crl:33-37,45`. Anything >16B (AVX2 32B, AVX-512 64B — and `hostfeat`
explicitly enables those widths) should be MEMORY class on the stack per
the ABI; here it goes in an xmm reg / xmm0. Also `typeIsSse` returns true
for `Vector` regardless of width.

### B4. Aggregate returns assume `rax:rdx` always.

`iselRet`/`emitCallResult` return ≤16B aggregates as an integer pair
(`isel_term.crl:408-423`, `calls.crl:195-205`). SysV classifies each
eightbyte INTEGER/SSE independently — `{double,double}` must come back in
`xmm0:xmm1`, `{i32,i32}` in `rax`. This only works for their own functions
if the frontend agrees; any real extern aggregate return (e.g.
`complex double`, `__int128`-in-struct edge cases) mismatches. LLVM does
per-eightbyte classification, MERGE, SSEUP handling, the works.

### B5. No `MEMORY`/`X87`/`COMPLEX_X87` classes at all.

`classifyArg` never returns `MEMORY` (`linux.crl:49-52`), aggregates are
always passed as pointers. Internally consistent, but it's a custom ABI,
not SysV — worth stating plainly since it caps interop.

### B6. Tail calls.

`sib` requires `nStack==0` and identical return type (`calls.crl:317-319`)
— reasonable v1, but `musttail` with stack args silently degrades to a
normal call (correct, but `musttail` semantics broken — LLVM errors or
handles it).

## C. Naive emissions vs LLVM (correct but sloppy)

- **C1.** `mul` by non-{2,3,5,9} const → `imul $imm` always; LLVM uses
  `shl` for powers of two and `lea` scale forms. No `shl`-for-`*2^k`
  anywhere.
- **C3.** Division/remainder by a *constant* → always a real `div`/`idiv`.
  LLVM's biggest int win is reciprocal-multiply (`x/10` → `mulhi`+shifts).
  Nothing here.
- **C4.** `rep movsb` byte-wise for aggregate copy/return
  (`isel_mem.crl:223-232`, `isel_term.crl:403-406`) — 8× slower than
  `rep movsq`; LLVM emits `movsq` or a `memcpy` call for large objects.
- **C5.** Every scalar float constant materializes as
  `movq $bits,%r10; movq %r10,%xmm` (`core.crl:1264`) — LLVM uses one
  `movsd .LCPI(%rip)`. Same count-ish, but burns `r10` and can't fold into
  a mem operand.
- **C6.** xmm↔xmm moves always `movaps` even for scalar `movss`/`movsd`
  domains (`core.crl:1283`) — harmless, just non-idiomatic.
- **C7.** Block layout is a single greedy trace (`emit.crl:528-581`) — no
  machine-block-placement, no branch-probability, no loop rotation
  awareness beyond "backward edge wins". Fine for v1, far from LLVM.
- **C8.** No shrink-wrapping: prologue is always at entry even when only
  one path needs the frame.
- **C9.** `shl $0`/`add $0`-class no-ops mostly filtered
  (`isel_int.crl:179-185`) but `shl $0` still emits; `cmp $0` → `test` is
  done (nice).
- **C10.** Caps that silently degrade: switch jump table only when
  `span<=256 && span<=ncases*8` (`isel_term.crl:271`) — reasonable; call
  args `>32` → comment + skipped call (`calls.crl:257-261`); inline asm
  `>24` operands → `ud2`; mem-CSE table 32 entries/block — the CSE one is
  fine, the others are hard failures or silent drops.
- **C11.** `popcnt`/`lzcnt`/`tzcnt` emitted unconditionally
  (`isel_int.crl:597-615`). Baseline x86-64 doesn't guarantee POPCNT
  (Nehalem+) or BMI `lzcnt`/`tzcnt` — LLVM guards these behind features
  and emits `rep bsf` fallbacks. `hostfeat` only tracks AVX bits — nothing
  prevents SIGILL on a baseline target.
- **C12.** String constants never merged/deduplicated; each gets its own
  `.Lstr_N` (`emit.crl:1195-1209`). LLVM merges.

## D. Things done right (worth keeping)

- Frameless functions with minimal `sub` for call alignment; correct
  16-byte math verified for both paths.
- Callee-saved pushes only for regs actually colored
  (`regalloc.crl:720-728`) — same outcome as LLVM's shrink-wrap-lite.
- Const-gep folding through `gepFoldRoot`/`memAddrFold` into single
  `sym+disp(%rip)`/`disp(%rbp)`/`disp(%reg)` operands — genuinely good,
  LLVM-ish.
- Fused `icmp`+`condbr` with correct flag-live ordering and phi-edge
  trampolines.
- PIC jump table with `.long` offsets — proper.
- `movzbl` after `setcc`, `zx8` tracking — good.
- Parallel-copy resolution for phi edges and arg moves with cycle
  breaking (modulo A6/A10).
- Div pairing (`sdiv`+`srem` on same operands share one `idiv`) — LLVM
  does this too.
- `lea`/`imul3` selection in `tryLeaAlu` — smarter than it needed to be.

## Priority order if you fix things

1. **A1** (rax/rdx clobber) — silent corruption, likely the "not capping"
   class of bug you're feeling.
2. **A2/A3/A4** — narrow-int correctness; pick one canonical form (I'd
   argue: keep producers zero/sign-extending and make `cmp` width-correct).
3. **A5** — decide what `Fma` means; if fused, you need an actual FMA
   lowering strategy.
4. **B1/B2** — the call sequence is where "naive" hurts most; a real
   parallel-copy arg shuffle fixes both perf and the >8B slot bug.
5. **A6/A7** — silent wrong-code paths should at least `ud2` loudly.

## Caveat

Reviewed source only — a `coral-selfbuild4` self-compile was running on
this machine during the review, so nothing here is verified against emitted
asm. Targeted `.crl` → `--emit-asm` test cases can confirm A1/A2
empirically once the build finishes.
