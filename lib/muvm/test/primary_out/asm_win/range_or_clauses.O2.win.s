	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	cmpq	$3, %rdi
	setg	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$20, %rdi
	setl	%dil
	movzbl	%dil, %edi
	movl	%esi, %r9d
	andl	%r8d, %r9d
	andl	%edi, %esi
	orl	%esi, %r9d
	movl	%r9d, %eax
	movzbl	%al, %eax
	retq
.Lfunc_end1:
                                        # -- End function



