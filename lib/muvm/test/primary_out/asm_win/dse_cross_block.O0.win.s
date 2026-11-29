	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	testq	%rdi, %rdi
	je	.LBB1_4
# %bb.2:
.LBB1_5:
	movq	$2, %rdi
# %bb.3:
.LBB1_6:
	movl	%edi, %eax
	retq
# %bb.1:
.LBB1_4:
	movq	$1, %rdi
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



