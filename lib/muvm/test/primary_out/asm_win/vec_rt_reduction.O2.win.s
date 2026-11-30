	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$152, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-136(%rbp), %rdi
	movq	$1, -136(%rbp)
	movq	$2, -128(%rbp)
	movq	$3, -120(%rbp)
	movq	$4, -112(%rbp)
	movq	$5, -104(%rbp)
	movq	$6, -96(%rbp)
	movq	$7, -88(%rbp)
	movq	$8, -80(%rbp)
	movq	$9, -72(%rbp)
	movq	$10, -64(%rbp)
	movq	$11, -56(%rbp)
	movq	$12, -48(%rbp)
	movq	$13, -40(%rbp)
	movq	$14, -32(%rbp)
	movq	$15, -24(%rbp)
	movq	$16, -16(%rbp)
	movq	-128(%rbp), %rsi
	leaq	1(%rsi), %r9
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r8
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rsi
	addq	$3, %r9
	leaq	4(%r9), %rcx
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rax
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r9
	addq	$5, %rcx
	leaq	6(%rcx), %rbx
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rdx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rcx
	addq	$7, %rbx
	addq	$8, %rbx
	addq	$9, %rbx
	addq	%r8, %rbx
	addq	%rsi, %rbx
	addq	%rax, %rbx
	addq	%r9, %rbx
	leaq	(%rbx,%rdx,1), %rsi
	addq	%rcx, %rsi
	movq	-16(%rbp), %rdi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	movdqa	0(%rsp), %xmm15
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



