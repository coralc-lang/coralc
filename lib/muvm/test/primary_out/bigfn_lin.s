	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB3_4:
	movq	seed(%rip), %rdi
	imulq	$40, %rdi, %rsi
	leaq	10800(%rsi), %rdi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	seed,@object
	.globl	seed
seed:
	.quad 0
	.size	seed, .-seed


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

