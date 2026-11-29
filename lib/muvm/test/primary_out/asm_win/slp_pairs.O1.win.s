	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$192, %rsp
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %r11
	movq	(%r11), %rax
	leaq	-128(%rbp), %r11
	movq	(%r11), %r9
	addq	%r9, %rax
	leaq	-192(%rbp), %r11
	movq	%rax, (%r11)
	leaq	-56(%rbp), %r9
	movq	(%r9), %r9
	leaq	-120(%rbp), %rax
	movq	(%rax), %rax
	addq	%rax, %r9
	leaq	-184(%rbp), %rax
	movq	%r9, (%rax)
	leaq	-48(%rbp), %r9
	movq	(%r9), %r9
	leaq	-112(%rbp), %rax
	movq	(%rax), %rax
	addq	%rax, %r9
	leaq	-176(%rbp), %rax
	movq	%r9, (%rax)
	leaq	-40(%rbp), %r9
	movq	(%r9), %r9
	leaq	-104(%rbp), %rax
	movq	(%rax), %rax
	addq	%rax, %r9
	leaq	-168(%rbp), %rax
	movq	%r9, (%rax)
	leaq	-32(%rbp), %r9
	movq	(%r9), %r9
	leaq	-96(%rbp), %rax
	movq	(%rax), %rax
	addq	%rax, %r9
	leaq	-160(%rbp), %rax
	movq	%r9, (%rax)
	leaq	-24(%rbp), %r8
	movq	(%r8), %r8
	leaq	-88(%rbp), %rsi
	movq	(%rsi), %rsi
	addq	%rsi, %r8
	leaq	-152(%rbp), %rsi
	movq	%r8, (%rsi)
	leaq	-192(%rbp), %r11
	movq	(%r11), %rdi
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



