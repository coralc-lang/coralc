	.att_syntax
	.file "muvm"

	.text
	.globl	pos                             # -- Begin function pos
	.p2align	4
	.type	pos,@function
pos:                                    # @pos
	.cfi_startproc
	movl	%edi, %r8d
	movq	%rsi, %r9
# %bb.0:
.LBB1_4:
	xorl	%edi, %edi
# %bb.1:
.LBB1_5:
	cmpq	%r9, %rdi
	jge	.Lphi1_15_f
	jmp	.LBB1_6
.Lphi1_15_f:
	movq	%rdi, %rax
# %bb.6:
.LBB1_10:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	testl	%r8d, %r8d
	jne	.LBB1_7
# %bb.4:
.LBB1_8:
	leaq	(%rdi,%rdi,2), %rsi
	movq	%rsi, %rax
	jmp	.LBB1_10
# %bb.3:
.LBB1_7:
	leaq	1(%rdi), %rax
# %bb.5:
.LBB1_9:
	leaq	1(%rdi), %rax
	movq	%rax, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
	.size	pos, .Lfunc_end1-pos
	.cfi_endproc
                                        # -- End function


	.text
	.globl	posarg                          # -- Begin function posarg
	.p2align	4
	.type	posarg,@function
posarg:                                 # @posarg
	.cfi_startproc
	movl	%edi, %r8d
	movq	%rsi, %r9
# %bb.0:
.LBB29_32:
	xorl	%edi, %edi
# %bb.1:
.LBB29_33:
	cmpq	%r9, %rdi
	jge	.Lphi29_42_f
	jmp	.LBB29_34
.Lphi29_42_f:
	movq	%rdi, %rax
# %bb.6:
.LBB29_38:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB29_34:
	testl	%r8d, %r8d
	jne	.LBB29_35
# %bb.4:
.LBB29_36:
	leaq	(%rdi,%rdi,4), %rsi
	movq	%rsi, %rax
	jmp	.LBB29_38
# %bb.3:
.LBB29_35:
	leaq	2(%rdi), %rax
# %bb.5:
.LBB29_37:
	leaq	1(%rdi), %rax
	movq	%rax, %rdi
	jmp	.LBB29_33
.Lfunc_end29:
	.size	posarg, .Lfunc_end29-posarg
	.cfi_endproc
                                        # -- End function


	.text
	.globl	neg                             # -- Begin function neg
	.p2align	4
	.type	neg,@function
neg:                                    # @neg
	.cfi_startproc
	movq	%rdi, %r8
# %bb.0:
.LBB54_56:
	xorl	%edi, %edi
# %bb.1:
.LBB54_57:
	cmpq	%r8, %rdi
	jge	.Lphi54_66_f
	jmp	.LBB54_58
.Lphi54_66_f:
	movq	%rdi, %rax
# %bb.6:
.LBB54_62:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB54_58:
	cmpq	$10, %rdi
	jl	.LBB54_59
# %bb.4:
.LBB54_60:
	leaq	(%rdi,%rdi,2), %rsi
	movq	%rsi, %rax
	jmp	.LBB54_62
# %bb.3:
.LBB54_59:
	leaq	1(%rdi), %r9
# %bb.5:
.LBB54_61:
	leaq	1(%rdi), %r9
	movq	%r9, %rdi
	jmp	.LBB54_57
.Lfunc_end54:
	.size	neg, .Lfunc_end54-neg
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

