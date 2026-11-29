	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	testq	%rdi, %rdi
	sete	%sil
	movzbl	%sil, %esi
	addq	$1, %rdi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



