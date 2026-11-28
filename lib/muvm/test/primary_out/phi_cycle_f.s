# ========================================================
# Module: aa_phi_cycle
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 288 bytes
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $288, %rsp
.Lmain_BB2:
    movabsq $0, %rax
    movq %rax, -8(%rbp)
    jmp .Lmain_BB3
.Lmain_BB3:
    movq -8(%rbp), %rax
    movabsq $7, %rcx
    cmpq %rcx, %rax
    setl %al
    movzbq %al, %rax
    movq %rax, -16(%rbp)
    movq -16(%rbp), %rax
    testq %rax, %rax
    jne .Lmain_BB4
    jmp .Lmain_BB5
.Lmain_BB4:
    movabsq $7, %rax
    movq %rax, -8(%rbp)
    jmp .Lmain_BB3
.Lmain_BB5:
    movq -8(%rbp), %rax
    movq %rax, -24(%rbp)
    movq -24(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


