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
	xorl	%esi, %esi
# %bb.1:
.LBB1_5:
	cmpq	%r9, %rdi
	jge	.Lphi1_15_f
	jmp	.LBB1_6
.Lphi1_15_f:
	movq	%rdi, %rax
# %bb.3:
.LBB1_10:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	leaq	1(%rdi), %rcx
	leaq	3(%rsi), %rdx
	testl	%r8d, %r8d
	je	.Lphi1_18_f
	movq	%rcx, %rdi
	movq	%rdx, %rsi
	jmp	.LBB1_5
.Lphi1_18_f:
	movq	%rsi, %rax
	jmp	.LBB1_10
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
	xorl	%esi, %esi
# %bb.1:
.LBB29_33:
	cmpq	%r9, %rdi
	jge	.Lphi29_42_f
	jmp	.LBB29_34
.Lphi29_42_f:
	movq	%rdi, %rax
# %bb.3:
.LBB29_38:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB29_34:
	leaq	1(%rdi), %rax
	leaq	5(%rsi), %rcx
	testl	%r8d, %r8d
	je	.Lphi29_43_f
	movq	%rax, %rdi
	movq	%rcx, %rsi
	jmp	.LBB29_33
.Lphi29_43_f:
	movq	%rsi, %rax
	jmp	.LBB29_38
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
# %bb.0:
.LBB54_56:
	xorl	%r10d, %r10d
	cmpq	%rdi, %r10
	jge	.Lphi54_126_f
	jmp	.LBB54_102
.Lphi54_126_f:
	xorl	%eax, %eax
# %bb.1:
.LBB54_62:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB54_102:
	movq	$1, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_134_f
	jmp	.LBB54_103
.Lphi54_134_f:
	movq	$1, %rax
	jmp	.LBB54_62
# %bb.3:
.LBB54_103:
	movq	$2, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_142_f
	jmp	.LBB54_106
.Lphi54_142_f:
	movq	$2, %rax
	jmp	.LBB54_62
# %bb.4:
.LBB54_106:
	movq	$3, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_150_f
	jmp	.LBB54_107
.Lphi54_150_f:
	movq	$3, %rax
	jmp	.LBB54_62
# %bb.5:
.LBB54_107:
	movq	$4, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_158_f
	jmp	.LBB54_110
.Lphi54_158_f:
	movq	$4, %rax
	jmp	.LBB54_62
# %bb.6:
.LBB54_110:
	movq	$5, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_166_f
	jmp	.LBB54_111
.Lphi54_166_f:
	movq	$5, %rax
	jmp	.LBB54_62
# %bb.7:
.LBB54_111:
	movq	$6, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_174_f
	jmp	.LBB54_114
.Lphi54_174_f:
	movq	$6, %rax
	jmp	.LBB54_62
# %bb.8:
.LBB54_114:
	movq	$7, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_182_f
	jmp	.LBB54_115
.Lphi54_182_f:
	movq	$7, %rax
	jmp	.LBB54_62
# %bb.9:
.LBB54_115:
	movq	$8, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_190_f
	jmp	.LBB54_118
.Lphi54_190_f:
	movq	$8, %rax
	jmp	.LBB54_62
# %bb.10:
.LBB54_118:
	movq	$9, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_198_f
	jmp	.LBB54_119
.Lphi54_198_f:
	movq	$9, %rax
	jmp	.LBB54_62
# %bb.11:
.LBB54_119:
	movq	$30, %rax
	jmp	.LBB54_62
.Lfunc_end54:
	.size	neg, .Lfunc_end54-neg
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

