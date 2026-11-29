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
	imulq	$2, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$8, %rsp
# %bb.0:
.LBB16_17:
	subq	$32, %rsp
	movq	$7, %rcx
	movq	$3, %rdx
	call	dup_test
	addq	$32, %rsp
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	retq
.Lfunc_end16:
                                        # -- End function



