	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rcx, %r8
# %bb.0:
.LBB1_3:
	leaq	-64(%rbp), %rdi
	movq	%rdi, %rsi
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rsi
	leaq	-40(%rbp), %rdi
	movq	$1, (%rsi)
	movq	$2, (%rdi)
	movq	(%rdi), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



