	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB3_4:
	movq	$9, g(%rip)
	movq	g(%rip), %rdi
	movl	%edi, %eax
	retq
.Lfunc_end3:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g
g:
	.quad 3


