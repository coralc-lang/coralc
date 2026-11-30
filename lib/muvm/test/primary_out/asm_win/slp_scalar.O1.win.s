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
	movq	-48(%rbp), %r8
	movq	-112(%rbp), %rsi
	addq	%rsi, %r8
	movq	%r8, -176(%rbp)
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



