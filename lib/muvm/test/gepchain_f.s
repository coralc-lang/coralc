# ========================================================
# Module: gepchain
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 256 bytes
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $256, %rsp
.Lmain_BB2:
    leaq -128(%rbp), %rax
    movq %rax, -136(%rbp)
    movq -136(%rbp), %rax
    movq %rax, -144(%rbp)
    movq -144(%rbp), %rax
    addq $3, %rax
    movq %rax, -152(%rbp)
    movq -152(%rbp), %rax
    addq $5, %rax
    movq %rax, -160(%rbp)
    movabsq $42, %rax
    movq -160(%rbp), %rcx
    movq %rax, (%rcx)
    movq -160(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -168(%rbp)
    movq -168(%rbp), %rax
    movq %rax, -176(%rbp)
    movq -176(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


