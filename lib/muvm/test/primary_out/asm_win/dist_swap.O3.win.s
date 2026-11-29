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
	leaq	-24(%rbp), %r9
	movq	$10, (%rax)
	movq	$1, (%r8)
	leaq	-56(%rbp), %rax
	movq	$20, (%rax)
	movq	$2, (%r9)
	movq	$11, (%rsi)
	leaq	-88(%rbp), %rsi
	movq	$12, (%rsi)
	movq	$30, (%rdi)
	leaq	-120(%rbp), %rdi
	movq	$40, (%rdi)
	movl	$54, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



