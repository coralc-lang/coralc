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
	movq	$30, -32(%rbp)
	movq	$40, -24(%rbp)
	movq	$50, -16(%rbp)
	movq	$60, -8(%rbp)
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	movq	-32(%rbp), %rax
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



