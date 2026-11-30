	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$384, %rsp
# %bb.0:
.LBB1_2:
	movq	$1, -128(%rbp)
	movq	$2, -120(%rbp)
	movq	$3, -112(%rbp)
	movq	$4, -104(%rbp)
	movq	$5, -96(%rbp)
	movq	$6, -88(%rbp)
	movq	$7, -80(%rbp)
	movq	$8, -72(%rbp)
	movq	$9, -64(%rbp)
	movq	$10, -56(%rbp)
	movq	$11, -48(%rbp)
	movq	$12, -40(%rbp)
	movq	$13, -32(%rbp)
	movq	$14, -24(%rbp)
	movq	$15, -16(%rbp)
	movq	$16, -8(%rbp)
	movq	$10, -256(%rbp)
	movq	$20, -248(%rbp)
	movq	$30, -240(%rbp)
	movq	$40, -232(%rbp)
	movq	$50, -224(%rbp)
	movq	$60, -216(%rbp)
	movq	$70, -208(%rbp)
	movq	$80, -200(%rbp)
	movq	$90, -192(%rbp)
	movq	$100, -184(%rbp)
	movq	$110, -176(%rbp)
	movq	$120, -168(%rbp)
	movq	$130, -160(%rbp)
	movq	$140, -152(%rbp)
	movq	$150, -144(%rbp)
	movq	$160, -136(%rbp)
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_3:
	cmpq	$16, %r9
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	movq	-384(%rbp), %rsi
	movq	-264(%rbp), %rdi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	leaq	-128(%rbp), %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	(%rax), %rax
	leaq	-256(%rbp), %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	addq	%rcx, %rax
	leaq	-384(%rbp), %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	%rax, (%rcx)
# %bb.3:
.LBB1_5:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



