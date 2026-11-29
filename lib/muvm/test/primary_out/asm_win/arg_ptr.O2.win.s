	.text
	.globl	write                           # -- Begin function write
	.p2align	4
	.def	write; .scl 2; .type 32; .endef
write:                                  # @write
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	movq	%rsi, (%rdi)
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB7_8:
	movl	$5, %eax
	retq
.Lfunc_end7:
                                        # -- End function



