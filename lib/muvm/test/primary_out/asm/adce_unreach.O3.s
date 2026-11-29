	.att_syntax
	.file "muvm"

	.text
	.globl	g                               # -- Begin function g
	.p2align	4
	.type	g,@function
g:                                      # @g
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	g, .Lfunc_end1-g
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

