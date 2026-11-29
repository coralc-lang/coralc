	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	$2, (%rdi)
	movq	$1, %rax
	retq
.Lfunc_end1:
                                        # -- End function



