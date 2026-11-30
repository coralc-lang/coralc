	.text
	.globl	side                            # -- Begin function side
	.p2align	4
	.def	side; .scl 2; .type 32; .endef
side:                                   # @side
# %bb.0:
.LBB1_2:
	movq	$1, %rax
	retq
.Lfunc_end1:
                                        # -- End function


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
.LBB5_6:
	leaq	-128(%rbp), %rsi
	leaq	-256(%rbp), %rdi
	movups	(%rsi), %xmm1
	movq	$1, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	movups	%xmm2, (%rdi)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-240(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-224(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-208(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-192(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-176(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-160(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-144(%rbp), %r11
	movups	%xmm2, (%r11)
	xorl	%eax, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end5:
                                        # -- End function



