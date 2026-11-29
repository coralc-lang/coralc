	.text
	.globl	dup_test                        # -- Begin function dup_test
	.p2align	4
	.def	dup_test; .scl 2; .type 32; .endef
dup_test:                               # @dup_test
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	cmpq	$5, %rsi
	jg	.LBB1_5
# %bb.2:
.LBB1_6:
	xorl	%esi, %esi
	subq	%rdi, %rsi
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB1_5:
	shl	$1, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB16_17:
	movl	$14, %eax
	retq
.Lfunc_end16:
                                        # -- End function



