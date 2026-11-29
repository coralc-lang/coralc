	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	cmpq	%r8, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	testq	%rdi, %rdi
	setg	%dil
	movzbl	%dil, %edi
	andl	%r8d, %esi
	andl	%edi, %esi
	movl	%esi, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



