	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$128, %rsp
# %bb.0:
.LBB1_2:
	leaq	-32(%rbp), %r8
	leaq	-64(%rbp), %rax
	leaq	-96(%rbp), %rsi
	leaq	-128(%rbp), %rdi
	movq	$10, -64(%rbp)
	movq	$1, -32(%rbp)
	movq	$20, -56(%rbp)
	movq	$2, -24(%rbp)
	movq	$11, -96(%rbp)
	movq	$12, -88(%rbp)
	movq	$30, -128(%rbp)
	movq	$40, -120(%rbp)
	movl	$54, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



