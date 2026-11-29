	.att_syntax
	.file "muvm"

	.text
	.globl	sq1                             # -- Begin function sq1
	.p2align	4
	.type	sq1,@function
sq1:                                    # @sq1
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sq1, .Lfunc_end1-sq1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	cube1                           # -- Begin function cube1
	.p2align	4
	.type	cube1,@function
cube1:                                  # @cube1
	.cfi_startproc
# %bb.0:
.LBB11_13:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end11:
	.size	cube1, .Lfunc_end11-cube1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.type	use,@function
use:                                    # @use
	.cfi_startproc
# %bb.0:
.LBB23_24:
	movq	$72, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end23:
	.size	use, .Lfunc_end23-use
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

