	.att_syntax
	.file "muvm"

	.text
	.globl	acc                             # -- Begin function acc
	.p2align	4
	.type	acc,@function
acc:                                    # @acc
	.cfi_startproc
	movl	%edi, %r8d
# %bb.0:
.LBB1_4:
	testl	%r8d, %r8d
	je	.Lphi1_41_f
	xorl	%r8d, %r8d
	xorl	%edi, %edi
	jmp	.LBB1_5
.Lphi1_41_f:
	xorl	%esi, %esi
# %bb.3:
.LBB1_10:
	leaq	7(%rsi), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jge	.Lphi1_16_f
	jmp	.LBB1_6
.Lphi1_16_f:
	movq	%rdi, %rsi
	jmp	.LBB1_10
# %bb.2:
.LBB1_6:
	leaq	1(%r8), %r9
	movq	%r9, %r10
	movq	%r8, %r11
	movq	%r10, %r8
	movq	%r11, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
	.size	acc, .Lfunc_end1-acc
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

