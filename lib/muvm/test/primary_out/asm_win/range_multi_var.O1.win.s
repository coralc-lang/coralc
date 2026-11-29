	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	cmpq	$5, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$7, %rdi
	setl	%dil
	movzbl	%dil, %edi
	cmpq	$10, %r8
	setl	%r8b
	movzbl	%r8b, %r8d
	andl	%edi, %esi
	andl	%r8d, %esi
	movl	%esi, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



