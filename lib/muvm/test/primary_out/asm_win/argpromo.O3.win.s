	.text
	.globl	deref                           # -- Begin function deref
	.p2align	4
	.def	deref; .scl 2; .type 32; .endef
deref:                                  # @deref
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	shl	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	sum2                            # -- Begin function sum2
	.p2align	4
	.def	sum2; .scl 2; .type 32; .endef
sum2:                                   # @sum2
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB8_11:
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	kept                            # -- Begin function kept
	.p2align	4
	.def	kept; .scl 2; .type 32; .endef
kept:                                   # @kept
	movq	%rcx, %rdi
# %bb.0:
.LBB15_17:
	movq	(%rdi), %rsi
	movq	$9, (%rdi)
	movq	%rsi, %rax
	retq
.Lfunc_end15:
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.def	use; .scl 2; .type 32; .endef
use:                                    # @use
# %bb.0:
.LBB22_23:
	movq	$85, %rax
	retq
.Lfunc_end22:
                                        # -- End function



