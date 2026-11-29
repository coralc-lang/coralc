	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rsi
# %bb.0:
.LBB1_3:
	movl	%esi, %edi
	shl	$8, %edi
	movl	%esi, %r8d
	shr	$16, %r8d
	orl	%r8d, %edi
	leaq	0(%rsi), %r8
	leaq	1(%rsi), %r9
	cmpq	$5, %rsi
	setl	%sil
	movzbl	%sil, %esi
	movq	%r9, %rax
	movq	%r8, %r11
	testq	%rsi, %rsi
	cmovne	%r11, %rax
	addl	%eax, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



