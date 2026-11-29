	.text
	.globl	sumto                           # -- Begin function sumto
	.p2align	4
	.def	sumto; .scl 2; .type 32; .endef
sumto:                                  # @sumto
	pushq	%rbx
	movq	%rcx, %rbx
# %bb.0:
.LBB1_3:
	testq	%rbx, %rbx
	jle	.LBB1_4
# %bb.2:
.LBB1_5:
	leaq	-1(%rbx), %rdi
	subq	$32, %rsp
	movq	%rdi, %rcx
	call	sumto
	addq	$32, %rsp
	movq	%rax, %rsi
	addq	%rbx, %rsi
	movq	%rsi, %rax
	popq	%rbx
	retq
# %bb.1:
.LBB1_4:
	xorl	%eax, %eax
	popq	%rbx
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
.LBB15_16:
	subq	$32, %rsp
	movq	$5, %rcx
	call	sumto
	addq	$32, %rsp
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	retq
.Lfunc_end15:
                                        # -- End function



