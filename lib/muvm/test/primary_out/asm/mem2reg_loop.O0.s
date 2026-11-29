	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
# %bb.0:
.LBB1_3:
	xorl	%esi, %esi
# %bb.1:
.LBB1_4:
	cmpl	%edi, %esi
	jl	.LBB1_5
# %bb.3:
.LBB1_6:
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	leal	1(%rsi), %r8d
	movl	%r8d, %esi
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

