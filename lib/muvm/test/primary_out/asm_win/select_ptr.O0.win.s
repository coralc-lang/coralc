	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rcx, %r8
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rdi
	leaq	-32(%rbp), %rsi
	testq	%r8, %r8
	sete	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %r9
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %r9
	movq	(%r9), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



