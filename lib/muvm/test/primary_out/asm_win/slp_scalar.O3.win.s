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
	leaq	-64(%rbp), %r9
	leaq	-128(%rbp), %r8
	leaq	-192(%rbp), %rdi
	movq	(%r9), %rsi
	movq	(%r8), %rax
	addq	%rax, %rsi
	movq	%rsi, (%rdi)
	leaq	-48(%rbp), %r9
	movq	(%r9), %r9
	leaq	-112(%rbp), %r8
	movq	(%r8), %r8
	addq	%r8, %r9
	leaq	-176(%rbp), %rdi
	movq	%r9, (%rdi)
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



