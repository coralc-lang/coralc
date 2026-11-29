	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movl	%edi, %esi
	shl	$8, %esi
	movl	%edi, %r8d
	shr	$16, %r8d
	orl	%r8d, %esi
	leaq	1(%rdi), %rax
	cmpq	$5, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	movq	%rax, %r9
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %r9
	addl	%r9d, %esi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



