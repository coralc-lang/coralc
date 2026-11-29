	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$128, %rsp
# %bb.0:
.LBB1_2:
	leaq	-128(%rbp), %rdi
	xorl	%esi, %esi
	movq	$100, %r8
# %bb.1:
.LBB1_3:
	cmpq	$16, %rsi
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	movq	%r8, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %r9
	movq	%rsi, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %rcx
	cmpq	%r8, %rcx
	setl	%r9b
	movzbl	%r9b, %r9d
	movq	%r8, %rax
	movq	%rcx, %r11
	testq	%r9, %r9
	cmovne	%r11, %rax
# %bb.3:
.LBB1_5:
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%rax, %r8
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



