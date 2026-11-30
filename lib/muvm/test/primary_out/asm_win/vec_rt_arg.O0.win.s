	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$256, %rsp
	movq	%rcx, %r8
# %bb.0:
.LBB1_3:
	movq	%r8, -128(%rbp)
	movq	%r8, -120(%rbp)
	movq	%r8, -112(%rbp)
	movq	%r8, -104(%rbp)
	movq	%r8, -96(%rbp)
	movq	%r8, -88(%rbp)
	movq	%r8, -80(%rbp)
	movq	%r8, -72(%rbp)
	movq	%r8, -64(%rbp)
	movq	%r8, -56(%rbp)
	movq	%r8, -48(%rbp)
	movq	%r8, -40(%rbp)
	movq	%r8, -32(%rbp)
	movq	%r8, -24(%rbp)
	movq	%r8, -16(%rbp)
	movq	%r8, -8(%rbp)
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	$16, %r8
	jl	.LBB1_5
# %bb.4:
.LBB1_7:
	movq	-256(%rbp), %rsi
	movq	-136(%rbp), %rdi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_5:
	leaq	-128(%rbp), %r9
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %r9
	imulq	$3, %r9
	leaq	-256(%rbp), %rax
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%r9, (%rax)
# %bb.3:
.LBB1_6:
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_4
.Lfunc_end1:
                                        # -- End function



