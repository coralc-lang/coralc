# ========================================================
# Module: aa_phi_unknown
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ========================================================
# Function: @mkptr
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 288 bytes
# ========================================================
    .text
.globl mkptr
.type mkptr, @function
mkptr:
    pushq %rbp
    movq %rsp, %rbp
    subq $288, %rsp
.Lmkptr_BB2:
    leaq -8(%rbp), %rax
    movq %rax, -16(%rbp)
    movq -16(%rbp), %rax
    jmp .Lmkptr_epilogue
.Lmkptr_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 336 bytes
#   arg[0] -> -8(%rbp)
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $336, %rsp
    movq %rdi, -8(%rbp)
.Lmain_BB7:
    leaq -16(%rbp), %rax
    movq %rax, -24(%rbp)
    leaq -32(%rbp), %rax
    movq %rax, -40(%rbp)
    movq -8(%rbp), %rax
    movabsq $0, %rcx
    cmpq %rcx, %rax
    sete %al
    movzbq %al, %rax
    movq %rax, -48(%rbp)
    movq -24(%rbp), %rax
    movq %rax, -56(%rbp)
    movq -48(%rbp), %rax
    testq %rax, %rax
    jne .Lmain_BB10
    jmp .Lmain_BB9
.Lmain_BB9:
    movq -40(%rbp), %rax
    movq %rax, -56(%rbp)
    jmp .Lmain_BB10
.Lmain_BB10:
    movq -56(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -64(%rbp)
    movq -64(%rbp), %rax
    movq %rax, -72(%rbp)
    movq -72(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


