	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
# %bb.0:
.LBB1_2:
	leaq	-32(%rbp), %rdi
	leaq	-31(%rbp), %rsi
	movq	$1, (%rdi)
	movq	$2, (%rsi)
	leaq	-16(%rbp), %r11
	movq	$3, (%r11)
	movq	(%rdi), %rsi
	leaq	-16(%rbp), %r11
	movq	(%r11), %r8
	leaq	(%rsi,%r8,1), %rdi
	addq	%rsi, %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



