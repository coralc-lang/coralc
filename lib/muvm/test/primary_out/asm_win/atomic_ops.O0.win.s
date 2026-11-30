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
.LBB1_2:
	leaq	-24(%rbp), %rbx
	movq	$5, -24(%rbp)
	movq	%rbx, %rcx
	movq	$6, %rdx
	movq	(%rcx), %rax
.Lmain_rmw7:
	movq	%rax, %r8
	addq	%rdx, %r8
	lock	cmpxchgq %r8, (%rcx)
	jne	.Lmain_rmw7
	movq	%rax, %rdi
	movq	-24(%rbp), %rsi
	addl	%edi, %esi
	subl	$6, %esi
	movl	%esi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



