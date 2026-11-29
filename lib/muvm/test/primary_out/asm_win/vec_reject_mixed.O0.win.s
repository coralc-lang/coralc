	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$384, %rsp
# %bb.0:
.LBB1_2:
	leaq	-128(%rbp), %rdi
	leaq	-192(%rbp), %rsi
	leaq	-320(%rbp), %r8
	leaq	-384(%rbp), %r9
	xorl	%eax, %eax
# %bb.1:
.LBB1_3:
	cmpq	$16, %rax
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %rcx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	movq	%r8, %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	movq	%rsi, %rcx
	movq	%rax, %r11
	imulq	$4, %r11
	addq	%r11, %rcx
	movl	(%rcx), %ecx
	movq	%r9, %rdx
	movq	%rax, %r11
	imulq	$4, %r11
	addq	%r11, %rdx
	movl	%ecx, (%rdx)
# %bb.3:
.LBB1_5:
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



