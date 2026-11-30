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
.LBB1_2:
	leaq	-24(%rbp), %rdi
	leaq	-40(%rbp), %rbx
	movq	$7, -24(%rbp)
	movq	0(%rdi), %r10
	addq	$1, %r10
	movq	%r10, (%rbx)
	movq	-40(%rbp), %rdi
	movl	%edi, %eax
	movdqa	0(%rsp), %xmm15
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



