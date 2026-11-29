	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	cmpq	$5, %rsi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$7, %rsi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setl	%dil
	movzbl	%dil, %edi
	andl	%esi, %r8d
	andl	%edi, %r8d
	movl	%r8d, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



