	.att_syntax
	.file "muvm"

	.text
	.globl	fa                              # -- Begin function fa
	.p2align	4
	.type	fa,@function
fa:                                     # @fa
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	fa, .Lfunc_end1-fa
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fb                              # -- Begin function fb
	.p2align	4
	.type	fb,@function
fb:                                     # @fb
	.cfi_startproc
# %bb.0:
.LBB5_6:
	movq	$22, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end5:
	.size	fb, .Lfunc_end5-fb
	.cfi_endproc
                                        # -- End function


	.text
	.globl	pick                            # -- Begin function pick
	.p2align	4
	.type	pick,@function
pick:                                   # @pick
	.cfi_startproc
# %bb.0:
.LBB9_11:
	testl	%edi, %edi
	je	.LBB9_19
	movq	$11, %rax
	jmp	.LBB9_20
# %bb.1:
.LBB9_19:
	movq	$22, %rax
# %bb.2:
.LBB9_20:
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end9:
	.size	pick, .Lfunc_end9-pick
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

