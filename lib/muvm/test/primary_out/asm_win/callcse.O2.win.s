	.text
	.globl	pure                            # -- Begin function pure
	.p2align	4
	.def	pure; .scl 2; .type 32; .endef
pure:                                   # @pure
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	caller                          # -- Begin function caller
	.p2align	4
	.def	caller; .scl 2; .type 32; .endef
caller:                                 # @caller
	movq	%rcx, %rdi
# %bb.0:
.LBB5_7:
	shl	$1, %rdi
	addq	$7, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end5:
                                        # -- End function



