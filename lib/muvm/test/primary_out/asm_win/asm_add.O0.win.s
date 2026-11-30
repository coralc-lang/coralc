	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$40, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-24(%rbp), %rbx
	movq	$40, -24(%rbp)
	pushq	%r12
	movq	(%rbx), %r10
	movq	$2, %r12
	addq	%r12, %r10
	movq	%r10, (%rbx)
	popq	%r12
	movq	-24(%rbp), %rdi
	movl	%edi, %eax
	movdqa	0(%rsp), %xmm15
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



