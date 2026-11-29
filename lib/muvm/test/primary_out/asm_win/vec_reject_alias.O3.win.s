	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$272, %rsp
	movdqa	%xmm15, 0(%rsp)
	movq	%rcx, %r9
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %rdi
	leaq	-256(%rbp), %r8
	movups	(%rdi), %xmm0
	movups	%xmm0, (%r8)
	movq	%rdi, %rsi
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rsi
	movq	$0, (%rsi)
	leaq	-112(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-240(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-96(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-224(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-80(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-208(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-64(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-192(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-48(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-176(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-32(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-160(%rbp), %r9
	movups	%xmm0, (%r9)
	movq	$0, (%rsi)
	leaq	-16(%rbp), %rdi
	movups	(%rdi), %xmm0
	leaq	-144(%rbp), %r8
	movups	%xmm0, (%r8)
	movq	$0, (%rsi)
	xorl	%eax, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



