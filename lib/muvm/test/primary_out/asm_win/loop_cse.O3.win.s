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
	leaq	-32(%rbp), %r9
	movq	$30, (%r9)
	leaq	-24(%rbp), %rax
	movq	$40, (%rax)
	leaq	-16(%rbp), %rax
	movq	$50, (%rax)
	leaq	-8(%rbp), %r9
	movq	$60, (%r9)
	xorl	%r8d, %r8d
	xorl	%esi, %esi
# %bb.1:
.LBB1_4:
	addq	$111, %rsi
	addq	$1, %r8
	cmpq	%rdi, %r8
	jl	.LBB1_4
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



