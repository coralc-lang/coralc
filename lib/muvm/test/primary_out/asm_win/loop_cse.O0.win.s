	.text
	.globl	lc_invariant                    # -- Begin function lc_invariant
	.p2align	4
	.def	lc_invariant; .scl 2; .type 32; .endef
lc_invariant:                           # @lc_invariant
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	-32(%rbp), %r11
	movq	$30, (%r11)
	leaq	-24(%rbp), %rax
	movq	$40, (%rax)
	leaq	-16(%rbp), %rax
	movq	$50, (%rax)
	leaq	-8(%rbp), %rax
	movq	$60, (%rax)
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	leaq	-32(%rbp), %r11
	movq	(%r11), %rax
	addq	$7, %rax
	imulq	$3, %rax
	addq	%rax, %r8
# %bb.2:
.LBB1_5:
	addq	$1, %r9
	cmpq	%rdi, %r9
	jl	.LBB1_4
# %bb.3:
.LBB1_6:
	movq	%r8, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



