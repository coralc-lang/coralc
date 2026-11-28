# ========================================================
# Module: nestedagg
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 224 bytes
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $224, %rsp
.Lmain_BB2:
    leaq -24(%rbp), %rax
    movq %rax, -32(%rbp)
    movq -32(%rbp), %rax
    movq %rax, -40(%rbp)
    movq -40(%rbp), %rax
    addq $8, %rax
    movq %rax, -48(%rbp)
    movq -48(%rbp), %rax
    movq %rax, -56(%rbp)
    movq -56(%rbp), %rax
    addq $8, %rax
    movq %rax, -64(%rbp)
    movq -64(%rbp), %rax
    addq $1, %rax
    movq %rax, -72(%rbp)
    movq -72(%rbp), %rax
    movq %rax, -80(%rbp)
    movabsq $42, %rax
    movq -80(%rbp), %rcx
    movq %rax, (%rcx)
    movq -80(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -88(%rbp)
    movq -88(%rbp), %rax
    movq %rax, -96(%rbp)
    movq -32(%rbp), %rax
    movq %rax, -104(%rbp)
    movq -104(%rbp), %rax
    movq %rax, -112(%rbp)
    movq -112(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -120(%rbp)
    movq -120(%rbp), %rax
    movq %rax, %xmm0
    movabsq $9094988921128908188, %rcx
    movq %rcx, %xmm1
    ucomisd %xmm1, %xmm0
    setb %al
    setnp %cl
    and %cl, %al
    movzbq %al, %rax
    movq %rax, -128(%rbp)
    movq -128(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -136(%rbp)
    movq -96(%rbp), %rax
    movq -136(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -144(%rbp)
    movq -144(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


