	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	movl	%r8d, %edi
	shl	$24, %edi
	andl	$4278190080, %edi
	movl	%r8d, %esi
	shl	$8, %esi
	andl	$16711680, %esi
	movl	%r8d, %r9d
	shr	$8, %r9d
	andl	$65280, %r9d
	shr	$24, %r8d
	andl	$255, %r8d
	orl	%esi, %edi
	orl	%edi, %r9d
	movl	%r8d, %edi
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

