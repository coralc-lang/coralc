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
	movq	-64(%rbp), %rsi
	movq	-128(%rbp), %rax
	addq	%rax, %rsi
	movq	%rsi, -192(%rbp)
	movq	-48(%rbp), %r9
	movq	-112(%rbp), %r8
	addq	%r8, %r9
	movq	%r9, -176(%rbp)
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



