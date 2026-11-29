	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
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
	subq	$232, %rsp
	movq	%rsi, %r8
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	leaq	-1(%rdi), %r15
	movabsq	$144115188075855873, %r11
	cmpq	%r11, %rdi
	setbe	%r13b
	movzbl	%r13b, %r13d
	movq	$1, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movq	%r15, %r10
	movq	%r10, %xmm2
	punpcklqdq	%xmm2, %xmm2
	movaps	%xmm0, %xmm15
	movups	%xmm15, -264(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -248(%rbp)
	movq	-264(%rbp), %r10
	movq	-248(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -232(%rbp)
	movq	-256(%rbp), %r10
	movq	-240(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -224(%rbp)
	movups	-232(%rbp), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	movq	%xmm2, %r10
	movq	%r10, -48(%rbp)
	pshufd	$0x4E, %xmm2, %xmm15
	movq	%xmm15, %r15
	movq	%r8, %r10
	movq	-48(%rbp), %r11
	imulq	$8, %r11
	addq	%r11, %r10
	movq	%r10, -56(%rbp)
	movq	%rsi, %r10
	movq	%r15, %r11
	imulq	$8, %r11
	addq	%r11, %r10
	movq	%r10, -64(%rbp)
	movq	-56(%rbp), %r10
	cmpq	%rsi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	movq	-64(%rbp), %r10
	cmpq	%r8, %r10
	setbe	%r10b
	movzbl	%r10b, %r10d
	movl	%r10d, -72(%rbp)
	orl	-72(%rbp), %r15d
	andl	%r15d, %r13d
	leaq	8(%r8), %r15
	testl	%r13d, %r13d
	je	.Lphi1_59_f
	jmp	.LBB1_60
.Lphi1_59_f:
	xorl	%r9d, %r9d
	movq	%r8, %rcx
	movq	%rsi, %rbx
	movq	%r15, %r13
# %bb.1:
.LBB1_6:
	movq	(%rcx), %rax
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
	movq	$0, (%rbx)
	movq	%rax, (%r13)
	leaq	1(%r9), %rax
	leaq	8(%rcx), %rdx
	leaq	8(%rbx), %r12
	leaq	8(%r13), %r14
	movq	%rax, %r9
	movq	%rdx, %rcx
	movq	%r12, %rbx
	movq	%r14, %r13
	jmp	.LBB1_6
# %bb.4:
.LBB1_29:
	cmpq	%rdi, %r8
	jae	.LBB1_8
# %bb.5:
.LBB1_30:
	movq	$0, (%rax)
	movq	%r12, (%rdx)
	leaq	1(%r8), %r9
	leaq	8(%rax), %rcx
	leaq	8(%rdx), %rbx
	movq	%r9, %r8
	movq	%rcx, %rax
	movq	%rbx, %rdx
	jmp	.LBB1_29
# %bb.6:
.LBB1_60:
	movq	(%r8), %r12
	leaq	8(%r8), %r13
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%r13, %rdx
	jmp	.LBB1_29
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

