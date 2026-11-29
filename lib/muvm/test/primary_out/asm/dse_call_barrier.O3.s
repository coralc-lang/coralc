	.att_syntax
	.file "muvm"

	.text
	.globl	touch                           # -- Begin function touch
	.p2align	4
	.type	touch,@function
touch:                                  # @touch
	.cfi_startproc
# %bb.0:
.LBB1_3:
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	touch, .Lfunc_end1-touch
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB6_8:
	movl	$2, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

