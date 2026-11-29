	.att_syntax
	.file "muvm"

	.text
	.globl	acc                             # -- Begin function acc
	.p2align	4
	.type	acc,@function
acc:                                    # @acc
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jl	.LBB1_6
# %bb.6:
.LBB1_10:
	leaq	7(%r9), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	testl	%edi, %edi
	jne	.LBB1_7
# %bb.4:
.LBB1_8:
	jmp	.LBB1_10
# %bb.3:
.LBB1_7:
# %bb.5:
.LBB1_9:
	leaq	1(%r8), %r9
	movq	%r9, %r10
	movq	%r8, %r11
	movq	%r10, %r8
	movq	%r11, %r9
	jmp	.LBB1_5
.Lfunc_end1:
	.size	acc, .Lfunc_end1-acc
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

