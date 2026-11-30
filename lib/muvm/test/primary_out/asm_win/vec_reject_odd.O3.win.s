	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$272, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-128(%rbp), %rsi
	leaq	-256(%rbp), %rdi
	movups	(%rsi), %xmm0
	movups	%xmm0, (%rdi)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-240(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-224(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-208(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-192(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-176(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-160(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	-16(%rbp), %rsi
	movq	%rsi, -144(%rbp)
	xorl	%eax, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



