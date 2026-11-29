	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	movl	$252, %eax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	invariant_square                # -- Begin function invariant_square
	.p2align	4
	.def	invariant_square; .scl 2; .type 32; .endef
invariant_square:                       # @invariant_square
	movq	%rcx, %rdi
# %bb.0:
.LBB7_9:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %r8
	shl	$1, %r8
	leaq	(%rsi,%r8,1), %rdi
	leaq	(%rsi,%rdi,1), %r8
	leaq	(%rsi,%r8,1), %rdi
	leaq	(%rsi,%rdi,1), %r8
	addq	%r8, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end7:
                                        # -- End function



