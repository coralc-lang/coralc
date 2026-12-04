# ========================================================
# Module: bigfn_lin
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ---- Global Variables ----
    .data
    .align 8
.globl seed
seed:
    .quad 0

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 304 bytes
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $304, %rsp
.Lmain_BB4:
    leaq seed(%rip), %rax
    movq (%rax), %rcx
    movq %rcx, -8(%rbp)
    movq -8(%rbp), %rax
    movabsq $40, %rcx
    imulq %rcx, %rax
    movq %rax, -16(%rbp)
    movq -16(%rbp), %rax
    movabsq $10800, %rcx
    addq %rcx, %rax
    movq %rax, -24(%rbp)
    movq -24(%rbp), %rax
    movq %rax, -32(%rbp)
    movq -32(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


