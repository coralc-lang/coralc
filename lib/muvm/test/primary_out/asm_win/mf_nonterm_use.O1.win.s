	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	cmpq	$10, %rdi
	setl	%dil
	movzbl	%dil, %edi
	addq	$40, %rdi
	cmpq	$50, %rdi
	jg	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	retq
.Lfunc_end1:
                                        # -- End function



