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
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$10, %rsi
	jl	.LBB1_4
# %bb.3:
.LBB1_5:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	movq	$3, %r9
	imulq	$7, %r9
	leaq	(%rdi,%r9,1), %r8
	leaq	1(%rsi), %r9
	movq	%r8, %rdi
	movq	%r9, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

