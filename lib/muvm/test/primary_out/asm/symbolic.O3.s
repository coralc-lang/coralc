	.att_syntax
	.file "muvm"

	.text
	.globl	symcpy                          # -- Begin function symcpy
	.p2align	4
	.type	symcpy,@function
symcpy:                                 # @symcpy
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$216, %rsp
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	leaq	-1(%rdi), %r14
	movabsq	$1152921504606846976, %r11
	cmpq	%r11, %rdi
	setbe	%r9b
	movzbl	%r9b, %r9d
	movq	$1, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movq	%r14, %r10
	movq	%r10, %xmm2
	punpcklqdq	%xmm2, %xmm2
	movaps	%xmm0, %xmm15
	movups	%xmm15, -248(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -232(%rbp)
	movq	-248(%rbp), %r10
	movq	-232(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -216(%rbp)
	movq	-240(%rbp), %r10
	movq	-224(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -208(%rbp)
	movups	-216(%rbp), %xmm1
	movq	$8, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	movq	%xmm2, %r10
	movq	%r10, -48(%rbp)
	pshufd	$0x4E, %xmm2, %xmm15
	movq	%xmm15, %r14
	movq	%r8, %r15
	movq	-48(%rbp), %r11
	addq	%r11, %r15
	movq	%rsi, %r10
	movq	%r14, %r11
	addq	%r11, %r10
	movq	%r10, -56(%rbp)
	cmpq	%rsi, %r15
	setbe	%r15b
	movzbl	%r15b, %r15d
	movq	-56(%rbp), %r10
	cmpq	%r8, %r10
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
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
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
	.size	symcpy, .Lfunc_end1-symcpy
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

