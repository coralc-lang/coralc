	.text
	.globl	diamond                         # -- Begin function diamond
	.p2align	4
	.def	diamond; .scl 2; .type 32; .endef
diamond:                                # @diamond
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movdqa	%xmm15, 0(%rsp)
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	movq	%rdi, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movq	%rsi, %r10
	movq	%r10, %xmm2
	punpcklqdq	%xmm2, %xmm2
	movaps	%xmm0, %xmm1
	paddq	%xmm2, %xmm1
	movq	%r8, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm1, %xmm15
	movups	%xmm15, -192(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -176(%rbp)
	movq	-192(%rbp), %r10
	movq	-176(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -160(%rbp)
	movq	-184(%rbp), %r10
	movq	-168(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -152(%rbp)
	movups	-160(%rbp), %xmm2
	movq	%xmm2, %rsi
	pshufd	$0x4E, %xmm2, %xmm15
	movq	%xmm15, %r8
	testq	%rdi, %rdi
	setg	%dil
	movzbl	%dil, %edi
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	shared_prefix                   # -- Begin function shared_prefix
	.p2align	4
	.def	shared_prefix; .scl 2; .type 32; .endef
shared_prefix:                          # @shared_prefix
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
	movq	%rcx, %rsi
	movl	%r8d, %edi
	movq	%rdx, %r8
# %bb.0:
.LBB20_24:
	movq	%rsi, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movq	%r8, %r10
	movq	%r10, %xmm1
	punpcklqdq	%xmm1, %xmm1
	movaps	%xmm0, %xmm2
	psubq	%xmm1, %xmm2
	movq	%xmm2, %rsi
	addq	$8, %rsi
	pshufd	$0x4E, %xmm2, %xmm15
	movq	%xmm15, %r8
	addq	$16, %r8
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end20:
                                        # -- End function



