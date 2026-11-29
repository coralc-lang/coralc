	.att_syntax
	.file "muvm"

	.text
	.globl	leaf                            # -- Begin function leaf
	.p2align	4
	.type	leaf,@function
leaf:                                   # @leaf
	.cfi_startproc
# %bb.0:
.LBB1_3:
	leaq	1(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	leaf, .Lfunc_end1-leaf
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB22_23:
	movl	$44, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	main, .Lfunc_end22-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

