	.text
	.globl	clob                            # -- Begin function clob
	.p2align	4
	.def	clob; .scl 2; .type 32; .endef
clob:                                   # @clob
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	leaq	-8(%rdi), %r9
	xorl	%eax, %eax
	movq	$7, %r12
	movq	%rdi, %rcx
	movq	%r9, %rdx
	movq	%rsi, %rbx
# %bb.1:
.LBB1_6:
	cmpq	%r8, %rax
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	movq	%r12, %rax
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB1_7:
	movq	(%rdx), %r13
	leaq	1(%r13), %r14
	movq	%r14, (%rcx)
	movq	(%rbx), %r13
	addq	$3, %r13
	movq	%r13, (%rbx)
	leaq	(%r12,%r14,1), %r13
	leaq	1(%rax), %r12
	leaq	64(%rcx), %r14
	leaq	64(%rdx), %r15
	leaq	64(%rbx), %r10
	movq	%r10, -48(%rbp)
	movq	%r12, %rax
	movq	%r13, %r12
	movq	%r14, %rcx
	movq	%r15, %rdx
	movq	-48(%rbp), %rbx
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



