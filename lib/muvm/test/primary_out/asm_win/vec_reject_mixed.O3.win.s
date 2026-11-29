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
.LBB1_2:
	leaq	-128(%rbp), %rsi
	leaq	-192(%rbp), %r9
	leaq	-320(%rbp), %rdi
	leaq	-384(%rbp), %r8
	movups	(%rsi), %xmm0
	movups	%xmm0, (%rdi)
	movups	(%r9), %xmm0
	movups	%xmm0, (%r8)
	leaq	-112(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-304(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-96(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-288(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-176(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-368(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-80(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-272(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-64(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-256(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-160(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-352(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-48(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-240(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-32(%rbp), %rax
	movups	(%rax), %xmm0
	leaq	-224(%rbp), %rax
	movups	%xmm0, (%rax)
	leaq	-144(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-336(%rbp), %r8
	movups	%xmm0, (%r8)
	leaq	-16(%rbp), %rsi
	movups	(%rsi), %xmm0
	leaq	-208(%rbp), %rdi
	movups	%xmm0, (%rdi)
	xorl	%eax, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



