	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movl	%edi, %esi
	shl	$8, %esi
	shr	$24, %edi
	orl	%edi, %esi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



