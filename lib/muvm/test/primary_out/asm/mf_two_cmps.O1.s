	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_3:
	leaq	3(%rdi), %r8
	cmpq	$10, %rdi
	jl	.LBB1_4
# %bb.2:
.LBB1_5:
	cmpq	$100, %r8
	jg	.LBB1_6
# %bb.4:
.LBB1_7:
	movl	$3, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB1_6:
	movl	$2, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

