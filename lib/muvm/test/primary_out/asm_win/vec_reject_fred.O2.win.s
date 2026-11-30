	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$80, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %rdi
	movups	(%rdi), %xmm0
	movaps	%xmm0, %xmm8
	pshufd	$0x4E, %xmm0, %xmm6
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	movaps	%xmm0, %xmm7
	pshufd	$0x4E, %xmm0, %xmm4
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	movaps	%xmm0, %xmm5
	pshufd	$0x4E, %xmm0, %xmm2
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm0
	movaps	%xmm0, %xmm3
	pshufd	$0x4E, %xmm0, %xmm1
	movq	$0, %r10
	movq	%r10, %xmm0
	addsd	%xmm8, %xmm0
	addsd	%xmm6, %xmm0
	addsd	%xmm7, %xmm0
	addsd	%xmm4, %xmm0
	addsd	%xmm5, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	addsd	%xmm1, %xmm0
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



