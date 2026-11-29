	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$8, %rsp
# %bb.0:
.LBB1_2:
	subq	$32, %rsp
	movq	$10, %rcx
	call	ticket
	addq	$32, %rsp
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	ticket                          # -- Begin function ticket
	.p2align	4
	.def	ticket; .scl 2; .type 32; .endef
ticket:                                 # @ticket
	movq	%rcx, %rsi
# %bb.0:
.LBB7_9:
# %bb.1:
.LBB7_10:
	cmpq	$1000, %rsi
	jge	.Lphi7_19_f
	jmp	.LBB7_11
.Lphi7_19_f:
	xorl	%esi, %esi
# %bb.6:
.LBB7_15:
	addq	$42, %rsi
	movq	%rsi, %rax
	retq
# %bb.2:
.LBB7_11:
	xorl	%r8d, %r8d
	xorl	%edi, %edi
# %bb.3:
.LBB7_12:
	cmpq	%rsi, %r8
	jge	.Lphi7_25_f
	jmp	.LBB7_13
.Lphi7_25_f:
	movq	%rdi, %rsi
	jmp	.LBB7_15
# %bb.4:
.LBB7_13:
	leaq	2(%rdi), %r9
	cmpq	$3, %r8
	jne	.LBB7_14
	movq	%rdi, %rsi
	jmp	.LBB7_15
# %bb.5:
.LBB7_14:
	leaq	1(%r8), %rax
	movq	%rax, %r8
	movq	%r9, %rdi
	jmp	.LBB7_12
.Lfunc_end7:
                                        # -- End function



