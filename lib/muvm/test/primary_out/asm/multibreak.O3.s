	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movl	$48, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ticket                          # -- Begin function ticket
	.p2align	4
	.type	ticket,@function
ticket:                                 # @ticket
	.cfi_startproc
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
	leaq	42(%rdi), %rax
	.cfi_def_cfa %rsp, 8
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
	.size	ticket, .Lfunc_end7-ticket
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

