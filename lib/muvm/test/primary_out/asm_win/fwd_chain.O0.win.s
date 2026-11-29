	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
# %bb.0:
.LBB1_2:
	movq	$1, %rdi
	addq	$2, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function



