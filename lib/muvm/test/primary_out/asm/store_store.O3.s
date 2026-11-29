	.att_syntax
	.file "muvm"

	.text
	.globl	ss                              # -- Begin function ss
	.p2align	4
	.type	ss,@function
ss:                                     # @ss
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
	subq	$888, %rsp
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	leaq	-1(%r8), %r14
	movabsq	$1152921504606846976, %r11
	cmpq	%r11, %r8
	setbe	%r9b
	movzbl	%r9b, %r9d
	movq	$1, %r10
	movq	%r10, %xmm1
	punpcklqdq	%xmm1, %xmm1
	movq	%r14, %r10
	movq	%r10, %xmm2
	punpcklqdq	%xmm2, %xmm2
	movaps	%xmm1, %xmm15
	movups	%xmm15, -344(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -328(%rbp)
	movq	-344(%rbp), %r10
	movq	-328(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -312(%rbp)
	movq	-336(%rbp), %r10
	movq	-320(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -304(%rbp)
	movups	-312(%rbp), %xmm3
	movq	$8, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm3, %xmm4
	paddq	%xmm0, %xmm4
	movq	%xmm4, %r10
	movq	%r10, -48(%rbp)
	pshufd	$0x4E, %xmm4, %xmm15
	movq	%xmm15, %r14
	movq	%rdi, %r15
	movq	-48(%rbp), %r11
	addq	%r11, %r15
	movq	%rsi, %r10
	movq	%r14, %r11
	addq	%r11, %r10
	movq	%r10, -56(%rbp)
	cmpq	%rsi, %r15
	setbe	%r14b
	movzbl	%r14b, %r14d
	movq	-56(%rbp), %r10
	cmpq	%rdi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	orl	%r15d, %r14d
	movaps	%xmm1, %xmm15
	movups	%xmm15, -536(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -520(%rbp)
	movq	-536(%rbp), %r10
	movq	-520(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -504(%rbp)
	movq	-528(%rbp), %r10
	movq	-512(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -496(%rbp)
	movups	-504(%rbp), %xmm3
	movaps	%xmm3, %xmm4
	paddq	%xmm0, %xmm4
	movq	%xmm4, %r10
	movq	%r10, -64(%rbp)
	pshufd	$0x4E, %xmm4, %xmm15
	movq	%xmm15, %r15
	movq	%rdi, %r10
	movq	-64(%rbp), %r11
	addq	%r11, %r10
	movq	%r10, -72(%rbp)
	movq	%rsi, %r10
	movq	%r15, %r11
	addq	%r11, %r10
	movq	%r10, -80(%rbp)
	movq	-72(%rbp), %r10
	cmpq	%rsi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	movq	-80(%rbp), %r10
	cmpq	%rdi, %r10
	setbe	%r10b
	movzbl	%r10b, %r10d
	movl	%r10d, -88(%rbp)
	orl	-88(%rbp), %r15d
	andl	%r15d, %r14d
	movaps	%xmm1, %xmm15
	movups	%xmm15, -728(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -712(%rbp)
	movq	-728(%rbp), %r10
	movq	-712(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -696(%rbp)
	movq	-720(%rbp), %r10
	movq	-704(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -688(%rbp)
	movups	-696(%rbp), %xmm3
	movaps	%xmm3, %xmm4
	paddq	%xmm0, %xmm4
	movq	%xmm4, %r10
	movq	%r10, -96(%rbp)
	pshufd	$0x4E, %xmm4, %xmm15
	movq	%xmm15, %r15
	movq	%rdi, %r10
	movq	-96(%rbp), %r11
	addq	%r11, %r10
	movq	%r10, -104(%rbp)
	movq	%rdi, %r10
	movq	%r15, %r11
	addq	%r11, %r10
	movq	%r10, -112(%rbp)
	movq	-104(%rbp), %r10
	cmpq	%rdi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	movq	-112(%rbp), %r10
	cmpq	%rdi, %r10
	setbe	%r10b
	movzbl	%r10b, %r10d
	movl	%r10d, -120(%rbp)
	orl	-120(%rbp), %r15d
	andl	%r15d, %r14d
	movaps	%xmm1, %xmm15
	movups	%xmm15, -920(%rbp)
	movaps	%xmm2, %xmm15
	movups	%xmm15, -904(%rbp)
	movq	-920(%rbp), %r10
	movq	-904(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -888(%rbp)
	movq	-912(%rbp), %r10
	movq	-896(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -880(%rbp)
	movups	-888(%rbp), %xmm3
	movaps	%xmm3, %xmm1
	paddq	%xmm0, %xmm1
	movq	%xmm1, %r10
	movq	%r10, -128(%rbp)
	pshufd	$0x4E, %xmm1, %xmm15
	movq	%xmm15, %r15
	movq	%rsi, %r10
	movq	-128(%rbp), %r11
	addq	%r11, %r10
	movq	%r10, -136(%rbp)
	movq	%rdi, %r10
	movq	%r15, %r11
	addq	%r11, %r10
	movq	%r10, -144(%rbp)
	movq	-136(%rbp), %r10
	cmpq	%rdi, %r10
	setbe	%r15b
	movzbl	%r15b, %r15d
	movq	-144(%rbp), %r10
	cmpq	%rsi, %r10
	setbe	%r10b
	movzbl	%r10b, %r10d
	movl	%r10d, -152(%rbp)
	orl	-152(%rbp), %r15d
	andl	%r15d, %r14d
	andl	%r14d, %r9d
	testl	%r9d, %r9d
	je	.Lphi1_91_f
	xorl	%r9d, %r9d
	movq	%rdi, %rax
	movq	%rsi, %rdx
	jmp	.LBB1_27
.Lphi1_91_f:
	xorl	%r9d, %r9d
	movq	%rdi, %rcx
	movq	%rsi, %rbx
# %bb.1:
.LBB1_6:
	cmpq	%r8, %r9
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
	movq	(%rcx), %rax
	movq	%rax, (%rbx)
	movq	%rax, (%rcx)
	leaq	1(%r9), %rax
	leaq	8(%rcx), %rdx
	leaq	8(%rbx), %r12
	movq	%rax, %r9
	movq	%rdx, %rcx
	movq	%r12, %rbx
	jmp	.LBB1_6
# %bb.4:
.LBB1_27:
	cmpq	%r8, %r9
	jae	.LBB1_8
# %bb.5:
.LBB1_28:
	movq	(%rax), %rcx
	movq	%rcx, (%rdx)
	movq	%rcx, (%rax)
	leaq	1(%r9), %rcx
	leaq	8(%rax), %rbx
	leaq	8(%rdx), %r13
	movq	%rcx, %r9
	movq	%rbx, %rax
	movq	%r13, %rdx
	jmp	.LBB1_27
.Lfunc_end1:
	.size	ss, .Lfunc_end1-ss
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

