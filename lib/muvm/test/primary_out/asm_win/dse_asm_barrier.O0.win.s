	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$56, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_3:
	leaq	-24(%rbp), %rbx
	leaq	-40(%rbp), %rdi
	movq	$1, -24(%rbp)
	movq	0(%rbx), %r10
	movq	%r10, (%rdi)
	movq	$2, -24(%rbp)
	movq	-24(%rbp), %rdi
	movl	%edi, %eax
	movdqa	0(%rsp), %xmm15
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



