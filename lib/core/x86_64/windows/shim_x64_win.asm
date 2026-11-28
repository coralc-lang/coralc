; shim_x64_win.asm — cpuid/xgetbv shims for core::cpuinfo (Win64 ABI).
; Build:  nasm -fwin64 -o shim_x64_win.obj shim_x64_win.asm
; Win64 args: rcx=leaf, rdx=sub, r8=out ; volatile regs only, rbx must be saved.

global cpuid_raw:function
global xgetbv_raw:function

section .text

cpuid_raw:
    push    rbx
    push    rsi
    mov     eax, ecx
    mov     ecx, edx
    cpuid
    mov     [r8], eax
    mov     [r8 + 4], ebx
    mov     [r8 + 8], ecx
    mov     [r8 + 12], edx
    pop     rsi
    pop     rbx
    ret

xgetbv_raw:
    mov     ecx, ecx          ; idx already in ecx (first arg)
    xgetbv
    shl     rdx, 32
    or      rax, rdx
    ret
