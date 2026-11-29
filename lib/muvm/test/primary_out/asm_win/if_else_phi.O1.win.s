	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	jmp	.LBB1_3
# %bb.2:
.LBB1_4:
	movq	$18446744073709551609, %rdi
# %bb.3:
.LBB1_5:
	movl	%edi, %eax
	retq
# %bb.1:
.LBB1_3:
	movq	$14, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



