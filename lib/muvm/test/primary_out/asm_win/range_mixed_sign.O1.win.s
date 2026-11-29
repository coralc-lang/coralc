	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	cmpq	$5, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$10, %rdi
	setb	%sil
	movzbl	%sil, %esi
	testq	%rdi, %rdi
	setg	%dil
	movzbl	%dil, %edi
	andl	%esi, %r8d
	andl	%edi, %r8d
	movl	%r8d, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



