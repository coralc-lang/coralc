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
	movq	$1, (%rdi)
	leaq	-120(%rbp), %r9
	movq	$2, (%r9)
	leaq	-112(%rbp), %r9
	movq	$3, (%r9)
	leaq	-104(%rbp), %r9
	movq	$4, (%r9)
	leaq	-96(%rbp), %r9
	movq	$5, (%r9)
	leaq	-88(%rbp), %r9
	movq	$6, (%r9)
	leaq	-80(%rbp), %r9
	movq	$7, (%r9)
	leaq	-72(%rbp), %r9
	movq	$8, (%r9)
	leaq	-64(%rbp), %r9
	movq	$9, (%r9)
	leaq	-56(%rbp), %r9
	movq	$10, (%r9)
	leaq	-48(%rbp), %r9
	movq	$11, (%r9)
	leaq	-40(%rbp), %r9
	movq	$12, (%r9)
	leaq	-32(%rbp), %r9
	movq	$13, (%r9)
	leaq	-24(%rbp), %r9
	movq	$14, (%r9)
	leaq	-16(%rbp), %r9
	movq	$15, (%r9)
	leaq	-8(%rbp), %r9
	movq	$16, (%r9)
	xorl	%r9d, %r9d
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$16, %r9
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %r8
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	(%r8), %rax
	leaq	(%rsi,%rax,1), %r8
# %bb.3:
.LBB1_5:
	leaq	1(%r9), %rsi
	movq	%rsi, %r9
	movq	%r8, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



