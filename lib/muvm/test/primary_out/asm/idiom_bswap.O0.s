	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	movq	%rdi, %r9
# %bb.0:
.LBB1_3:
	movl	%r9d, %edi
	shl	$24, %edi
	andl	$4278190080, %edi
	movl	%r9d, %esi
	shl	$8, %esi
	andl	$16711680, %esi
	movl	%r9d, %r8d
	shr	$8, %r8d
	andl	$65280, %r8d
	shr	$24, %r9d
	andl	$255, %r9d
	orl	%esi, %edi
	orl	%r8d, %edi
	orl	%r9d, %edi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

