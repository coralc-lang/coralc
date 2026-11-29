	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	movq	$10, %rdi
	addq	$20, %rdi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



