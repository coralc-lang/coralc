	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB5_6:
	movq	$7, g1(%rip)
	movq	g2(%rip), %rdi
	movl	%edi, %eax
	retq
.Lfunc_end5:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g1
g1:
	.quad 1

	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g2
g2:
	.quad 2


