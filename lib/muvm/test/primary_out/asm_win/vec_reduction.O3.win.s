	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$144, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-160(%rbp), %r9
	movups	(%r9), %xmm0
	movq	%xmm0, %rax
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r14
	leaq	-144(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rcx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r12
	leaq	-128(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r13
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rdx
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rbx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rsi
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r8
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rdi
	addq	%rax, %r14
	addq	%rcx, %r14
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rcx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rax
	addq	%r12, %r14
	addq	%r13, %r14
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r13
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r12
	addq	%rdx, %r14
	addq	%rbx, %r14
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rdx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r9
	addq	%rsi, %r14
	addq	%r8, %r14
	addq	%rdi, %r14
	addq	%rcx, %r14
	addq	%rax, %r14
	addq	%r13, %r14
	addq	%r12, %r14
	addq	%rdx, %r14
	addq	%r9, %r14
	movq	%r14, %rax
	movdqa	0(%rsp), %xmm15
	leaq	-32(%rbp), %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



