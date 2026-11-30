# ========================================================
# Module: aa_data_types
# Target OS: Linux / Unix (SystemV ABI)
# ========================================================

# ---- String Constants ----
    .section .rodata
    .align 1
msg:
    .asciz "data"

# ---- Global Variables ----
    .data
    .align 8
.globl cfg
cfg:
    .quad 40
    .quad 2
    .long 1
    .zero 4
    .long 1
    .long 2
    .long 3
    .zero 4
    .quad 0
    .data
    .align 8
.globl arr
arr:
    .quad 1
    .quad 2
    .quad 3
    .quad 4
    .data
    .align 8
.globl counter
counter:
    .quad 5
    .data
    .align 4
.globl color
color:
    .long 2
    .data
    .align 8
.globl u
u:
    .zero 8

# ========================================================
# Function: @readcfg
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 384 bytes
# ========================================================
    .text
.globl readcfg
.type readcfg, @function
readcfg:
    pushq %rbp
    movq %rsp, %rbp
    subq $384, %rsp
.Lreadcfg_BB22:
    leaq cfg(%rip), %rax
    movq %rax, %rdx
    movq (%rdx), %rcx
    movq %rcx, -16(%rbp)
    leaq 8(%rax), %rdx
    movq (%rdx), %rcx
    movq %rcx, -8(%rbp)
    movq -16(%rbp), %rax
    movq %rax, -24(%rbp)
    movq -8(%rbp), %rax
    movq %rax, -32(%rbp)
    leaq cfg(%rip), %rax
    addq $8, %rax
    movq %rax, -40(%rbp)
    movq -40(%rbp), %rax
    addq $8, %rax
    movq %rax, -48(%rbp)
    movq -48(%rbp), %rax
    movl (%rax), %ecx
    movq %rcx, -56(%rbp)
    leaq cfg(%rip), %rax
    addq $24, %rax
    movq %rax, -64(%rbp)
    movq -64(%rbp), %rax
    addq $8, %rax
    movq %rax, -72(%rbp)
    movq -72(%rbp), %rax
    movl (%rax), %ecx
    movq %rcx, -80(%rbp)
    movq -80(%rbp), %rax
    movl %eax, %eax
    movq %rax, -88(%rbp)
    movq -32(%rbp), %rax
    movq -24(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -96(%rbp)
    movq -88(%rbp), %rax
    movq -96(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -104(%rbp)
    movq -56(%rbp), %rax
    movq -104(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -112(%rbp)
    movq -112(%rbp), %rax
    jmp .Lreadcfg_epilogue
.Lreadcfg_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq

# ========================================================
# Function: @main
# ABI: SystemV (Linux/Unix)
# Attributes: [ leaf ]
# Stack Frame: 608 bytes
# ========================================================
    .text
.globl main
.type main, @function
main:
    pushq %rbp
    movq %rsp, %rbp
    subq $608, %rsp
.Lmain_BB39:
    movabsq $77, %rax
    leaq u(%rip), %rcx
    movq %rax, (%rcx)
    leaq u(%rip), %rax
    movq %rax, -8(%rbp)
    movq -8(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -16(%rbp)
    movq -16(%rbp), %rax
    movq %rax, %xmm0
    movabsq $9094988921128908188, %rcx
    movq %rcx, %xmm1
    ucomisd %xmm1, %xmm0
    setb %al
    setnp %cl
    and %cl, %al
    movzbq %al, %rax
    movq %rax, -24(%rbp)
    movq -24(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -32(%rbp)
    leaq msg(%rip), %rax
    movzbl (%rax), %ecx
    movq %rcx, -40(%rbp)
    leaq msg(%rip), %rax
    addq $1, %rax
    movq %rax, -48(%rbp)
    movq -48(%rbp), %rax
    movzbl (%rax), %ecx
    movq %rcx, -56(%rbp)
    leaq msg(%rip), %rax
    addq $2, %rax
    movq %rax, -64(%rbp)
    movq -64(%rbp), %rax
    movzbl (%rax), %ecx
    movq %rcx, -72(%rbp)
    leaq msg(%rip), %rax
    addq $3, %rax
    movq %rax, -80(%rbp)
    movq -80(%rbp), %rax
    movzbl (%rax), %ecx
    movq %rcx, -88(%rbp)
    movq -40(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -96(%rbp)
    movq -56(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -104(%rbp)
    movq -72(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -112(%rbp)
    movq -88(%rbp), %rax
    movzbl %al, %eax
    movq %rax, -120(%rbp)
    movq -96(%rbp), %rax
    movq -104(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -128(%rbp)
    movq -112(%rbp), %rax
    movq -128(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -136(%rbp)
    movq -120(%rbp), %rax
    movq -136(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -144(%rbp)
    movabsq $9, %rax
    leaq counter(%rip), %rcx
    movq %rax, (%rcx)
    leaq color(%rip), %rax
    movl (%rax), %ecx
    movq %rcx, -152(%rbp)
    leaq arr(%rip), %rax
    addq $24, %rax
    movq %rax, -160(%rbp)
    movq -160(%rbp), %rax
    movq (%rax), %rcx
    movq %rcx, -168(%rbp)
    movq -168(%rbp), %rax
    movq %rax, -176(%rbp)
    leaq cfg(%rip), %rax
    movq %rax, %rdx
    movq (%rdx), %rcx
    movq %rcx, -192(%rbp)
    leaq 8(%rax), %rdx
    movq (%rdx), %rcx
    movq %rcx, -184(%rbp)
    movq -192(%rbp), %rax
    movq %rax, -200(%rbp)
    movq -184(%rbp), %rax
    movq %rax, -208(%rbp)
    leaq cfg(%rip), %rax
    addq $8, %rax
    movq %rax, -216(%rbp)
    movq -216(%rbp), %rax
    addq $8, %rax
    movq %rax, -224(%rbp)
    movq -224(%rbp), %rax
    movl (%rax), %ecx
    movq %rcx, -232(%rbp)
    leaq cfg(%rip), %rax
    addq $24, %rax
    movq %rax, -240(%rbp)
    movq -240(%rbp), %rax
    addq $8, %rax
    movq %rax, -248(%rbp)
    movq -248(%rbp), %rax
    movl (%rax), %ecx
    movq %rcx, -256(%rbp)
    movq -256(%rbp), %rax
    movl %eax, %eax
    movq %rax, -264(%rbp)
    movq -208(%rbp), %rax
    movq -200(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -272(%rbp)
    movq -264(%rbp), %rax
    movq -272(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -280(%rbp)
    movq -232(%rbp), %rax
    movq -280(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -288(%rbp)
    movq -288(%rbp), %rax
    movq %rax, -296(%rbp)
    movq -152(%rbp), %rax
    movabsq $9, %rcx
    addq %rcx, %rax
    movq %rax, -304(%rbp)
    movq -176(%rbp), %rax
    movq -304(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -312(%rbp)
    movq -32(%rbp), %rax
    movq -312(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -320(%rbp)
    movq -144(%rbp), %rax
    movq -320(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -328(%rbp)
    movq -296(%rbp), %rax
    movq -328(%rbp), %rcx
    addq %rcx, %rax
    movq %rax, -336(%rbp)
    movq -336(%rbp), %rax
    jmp .Lmain_epilogue
.Lmain_epilogue:
    movq %rbp, %rsp
    popq %rbp
    retq


