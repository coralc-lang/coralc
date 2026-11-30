	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rdi
	movq	$111, -16(%rbp)
	movl	$7, -16(%rbp)
	movq	-16(%rbp), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	g                               # -- Begin function g
	.p2align	4
	.def	g; .scl 2; .type 32; .endef
g:                                      # @g
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB12_14:
	leaq	-16(%rbp), %rdi
	movl	$7, -16(%rbp)
	movq	$222, -16(%rbp)
	movq	-16(%rbp), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end12:
                                        # -- End function



