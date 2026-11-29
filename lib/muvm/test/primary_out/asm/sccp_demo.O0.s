	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movl	$1, %edi
	addl	$2, %edi
	cmpl	$10, %edi
	jg	.LBB1_3
# %bb.2:
.LBB1_4:
	movl	$7, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_3:
	leal	100(%rdi), %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

