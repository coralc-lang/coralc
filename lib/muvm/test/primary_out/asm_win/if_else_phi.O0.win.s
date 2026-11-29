	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	movq	$7, %r10
	cmpq	$5, %r10
	jg	.LBB1_3
# %bb.2:
.LBB1_4:
	xorl	%esi, %esi
	subq	$7, %rsi
	movq	%rsi, %r8
# %bb.3:
.LBB1_5:
	movl	%r8d, %eax
	retq
# %bb.1:
.LBB1_3:
	movq	$7, %rdi
	imulq	$2, %rdi
	movq	%rdi, %r8
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



