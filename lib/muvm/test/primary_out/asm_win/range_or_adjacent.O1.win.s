	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	cmpq	$10, %rdi
	setl	%r9b
	movzbl	%r9b, %r9d
	cmpq	$10, %rdi
	setge	%sil
	movzbl	%sil, %esi
	cmpq	$20, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$20, %rdi
	setge	%dil
	movzbl	%dil, %edi
	orl	%esi, %r9d
	orl	%edi, %r8d
	orl	%r8d, %r9d
	movl	%r9d, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



