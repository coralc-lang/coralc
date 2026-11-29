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
	movq	$7, %r10
	cmpq	$5, %r10
	jg	.LBB1_3
# %bb.2:
.LBB1_4:
	xorl	%esi, %esi
	subq	$7, %rsi
	movq	%rsi, %r8
# %bb.3:
.LBB1_5:
	movl	%r8d, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_3:
	movq	$7, %rdi
	imulq	$2, %rdi
	movq	%rdi, %r8
	jmp	.LBB1_5
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

