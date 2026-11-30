	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %r9
	leaq	-128(%rbp), %r8
	leaq	-192(%rbp), %rsi
	movups	(%r9), %xmm0
	movups	(%r8), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	movq	%xmm2, %rdi
	movups	%xmm2, (%rsi)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-176(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-160(%rbp), %r11
	movups	%xmm2, (%r11)
	movq	%rdi, %rax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



