	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	movl	$48, %eax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	ticket                          # -- Begin function ticket
	.p2align	4
	.def	ticket; .scl 2; .type 32; .endef
ticket:                                 # @ticket
	movq	%rcx, %rdi
# %bb.0:
.LBB7_9:
	cmpq	$1000, %rdi
	jge	.Lphi7_19_f
	xorl	%esi, %esi
	xorl	%r9d, %r9d
	jmp	.LBB7_12
.Lphi7_19_f:
	xorl	%edi, %edi
# %bb.3:
.LBB7_15:
	addq	$42, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB7_12:
	cmpq	%rdi, %rsi
	jge	.Lphi7_25_f
	jmp	.LBB7_13
.Lphi7_25_f:
	movq	%r9, %rsi
# %bb.4:
.LBB7_192:
	movq	%rsi, %rdi
	movq	%rsi, %rdi
	jmp	.LBB7_15
# %bb.2:
.LBB7_13:
	leaq	2(%r9), %rax
	leaq	1(%rsi), %r8
	cmpq	$3, %rsi
	jne	.Lphi7_30_f
	movq	%r9, %rsi
	jmp	.LBB7_192
.Lphi7_30_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	jmp	.LBB7_12
.Lfunc_end7:
                                        # -- End function



