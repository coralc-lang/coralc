	.text
	.globl	symcpy                          # -- Begin function symcpy
	.p2align	4
	.def	symcpy; .scl 2; .type 32; .endef
symcpy:                                 # @symcpy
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
	leaq	-1(%rdi), %r14
	movabsq	$1152921504606846976, %r11
	cmpq	%r11, %rdi
	setbe	%r9b
	movzbl	%r9b, %r9d
	leaq	8(%r14), %r15
	movq	%r8, %r10
	movq	%r15, %r11
	addq	%r11, %r10
	movq	%r10, -48(%rbp)
	movq	%rsi, %r14
	movq	%r15, %r11
	addq	%r11, %r14
	movq	-48(%rbp), %r10
	cmpq	%rsi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	cmpq	%r8, %r14
	setbe	%r14b
	movzbl	%r14b, %r14d
	orl	%r14d, %r15d
	andl	%r15d, %r9d
	testl	%r9d, %r9d
	je	.Lphi1_52_f
	xorl	%r9d, %r9d
	movq	%rsi, %rax
	movq	%r8, %rdx
	jmp	.LBB1_25
.Lphi1_52_f:
	xorl	%r9d, %r9d
	movq	%rsi, %rcx
	movq	%r8, %rbx
# %bb.1:
.LBB1_6:
	cmpq	%rdi, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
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
	movq	(%rbx), %rax
	movq	%rax, (%rcx)
	leaq	1(%r9), %rax
	leaq	8(%rcx), %rdx
	leaq	8(%rbx), %r12
	movq	%rax, %r9
	movq	%rdx, %rcx
	movq	%r12, %rbx
	jmp	.LBB1_6
# %bb.4:
.LBB1_25:
	cmpq	%rdi, %r9
	jae	.LBB1_8
# %bb.5:
.LBB1_26:
	movq	(%rdx), %rcx
	movq	%rcx, (%rax)
	leaq	1(%r9), %rcx
	leaq	8(%rax), %rbx
	leaq	8(%rdx), %r13
	movq	%rcx, %r9
	movq	%rbx, %rax
	movq	%r13, %rdx
	jmp	.LBB1_25
.Lfunc_end1:
                                        # -- End function



