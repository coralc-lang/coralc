	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$400, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %r9
	leaq	-256(%rbp), %r8
	leaq	-384(%rbp), %rsi
	movups	(%r9), %xmm0
	movups	(%r8), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	movq	%xmm2, %rdi
	movups	%xmm2, (%rsi)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-240(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-368(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-224(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-352(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-208(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-336(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-192(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-320(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-176(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-304(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-160(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-288(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-144(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-272(%rbp), %r11
	movups	%xmm2, (%r11)
	movq	%rdi, %rax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



