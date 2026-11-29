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
	leaq	-112(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-240(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-368(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-96(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-224(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-352(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-80(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-208(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-336(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-64(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-192(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-320(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-48(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-176(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-304(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-32(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-160(%rbp), %rax
	movups	(%rax), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-288(%rbp), %rax
	movups	%xmm2, (%rax)
	leaq	-16(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-144(%rbp), %r8
	movups	(%r8), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-272(%rbp), %rsi
	movups	%xmm2, (%rsi)
	movq	%rdi, %rax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



