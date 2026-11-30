	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
# %bb.0:
.LBB1_3:
	leaq	-24(%rbp), %rbx
	movq	$1, -24(%rbp)
	movq	%rbx, %rcx
	movq	$6, %rdx
	movq	(%rcx), %rax
.Lmain_rmw8:
	movq	%rax, %r8
	addq	%rdx, %r8
	lock	cmpxchgq %r8, (%rcx)
	jne	.Lmain_rmw8
	movq	%rax, %rdi
	movq	$2, -24(%rbp)
	movq	-24(%rbp), %rdi
	movl	%edi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



