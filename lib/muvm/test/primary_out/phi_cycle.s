	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_2:
	xorl	%edi, %edi
# %bb.1:
.LBB1_3:
	cmpq	$7, %rdi
	jl	.LBB1_4
# %bb.3:
.LBB1_5:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	movq	$7, %rdi
	jmp	.LBB1_3
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

