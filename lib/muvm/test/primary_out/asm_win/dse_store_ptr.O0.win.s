	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
# %bb.0:
.LBB1_3:
	leaq	-32(%rbp), %rdi
	leaq	-16(%rbp), %r10
	movq	%r10, (%rdi)
	leaq	-16(%rbp), %r10
	movq	%r10, (%rdi)
	movq	(%rdi), %rdi
	movq	(%rdi), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



