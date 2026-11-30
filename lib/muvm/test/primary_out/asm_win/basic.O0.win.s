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
	movq	$1, -16(%rbp)
	movq	$2, -15(%rbp)
	movq	$3, -32(%rbp)
	movq	-16(%rbp), %rsi
	movq	-32(%rbp), %r8
	leaq	(%rsi,%r8,1), %rdi
	addq	%rsi, %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



