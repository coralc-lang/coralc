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
	movq	-64(%rbp), %rax
	movq	-128(%rbp), %r9
	addq	%r9, %rax
	movq	%rax, -192(%rbp)
	movq	-56(%rbp), %r9
	movq	-120(%rbp), %rax
	addq	%rax, %r9
	movq	%r9, -184(%rbp)
	movq	-48(%rbp), %r9
	movq	-112(%rbp), %rax
	addq	%rax, %r9
	movq	%r9, -176(%rbp)
	movq	-40(%rbp), %r9
	movq	-104(%rbp), %rax
	addq	%rax, %r9
	movq	%r9, -168(%rbp)
	movq	-32(%rbp), %r9
	movq	-96(%rbp), %rax
	addq	%rax, %r9
	movq	%r9, -160(%rbp)
	movq	-24(%rbp), %r8
	movq	-88(%rbp), %rsi
	addq	%rsi, %r8
	movq	%r8, -152(%rbp)
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



