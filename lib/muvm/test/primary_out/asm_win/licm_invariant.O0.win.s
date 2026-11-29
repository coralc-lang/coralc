	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$8, %rsp
# %bb.0:
.LBB1_2:
	subq	$32, %rsp
	movq	$6, %rcx
	call	invariant_square
	addq	$32, %rsp
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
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
	xorl	%esi, %esi
	xorl	%r8d, %r8d
# %bb.1:
.LBB7_10:
	cmpq	$7, %rsi
	jl	.LBB7_11
# %bb.3:
.LBB7_12:
	movq	%r8, %rax
	retq
# %bb.2:
.LBB7_11:
	movq	%rdi, %rcx
	imulq	%rdi, %rcx
	leaq	1(%rsi), %r9
	leaq	(%r8,%rcx,1), %rax
	movq	%r9, %rsi
	movq	%rax, %r8
	jmp	.LBB7_10
.Lfunc_end7:
                                        # -- End function



