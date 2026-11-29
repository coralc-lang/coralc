	.att_syntax
	.file "muvm"

	.text
	.globl	pure                            # -- Begin function pure
	.p2align	4
	.type	pure,@function
pure:                                   # @pure
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	pure, .Lfunc_end1-pure
	.cfi_endproc
                                        # -- End function


	.text
	.globl	caller                          # -- Begin function caller
	.p2align	4
	.type	caller,@function
caller:                                 # @caller
	.cfi_startproc
# %bb.0:
.LBB5_7:
	shl	$1, %rdi
	leaq	7(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end5:
	.size	caller, .Lfunc_end5-caller
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

