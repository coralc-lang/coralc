	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_3:
	movq	$1, %rdi
	addq	$2, %rdi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



