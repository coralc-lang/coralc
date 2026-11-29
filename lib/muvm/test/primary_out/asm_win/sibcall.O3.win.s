	.text
	.globl	leaf                            # -- Begin function leaf
	.p2align	4
	.def	leaf; .scl 2; .type 32; .endef
leaf:                                   # @leaf
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB22_23:
	movl	$44, %eax
	retq
.Lfunc_end22:
                                        # -- End function



