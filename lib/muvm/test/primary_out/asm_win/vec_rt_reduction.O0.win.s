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
	movq	$1, -128(%rbp)
	movq	$2, -120(%rbp)
	movq	$3, -112(%rbp)
	movq	$4, -104(%rbp)
	movq	$5, -96(%rbp)
	movq	$6, -88(%rbp)
	movq	$7, -80(%rbp)
	movq	$8, -72(%rbp)
	movq	$9, -64(%rbp)
	movq	$10, -56(%rbp)
	movq	$11, -48(%rbp)
	movq	$12, -40(%rbp)
	movq	$13, -32(%rbp)
	movq	$14, -24(%rbp)
	movq	$15, -16(%rbp)
	movq	$16, -8(%rbp)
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
	leaq	-128(%rbp), %r8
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



