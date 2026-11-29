	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	movq	%rsi, %r8
# %bb.0:
.LBB1_4:
	cmpq	$5, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$7, %rdi
	setl	%dil
	movzbl	%dil, %edi
	cmpq	$10, %r8
	setl	%r8b
	movzbl	%r8b, %r8d
	andl	%edi, %esi
	andl	%r8d, %esi
	movl	%esi, %edi
	movzbl	%dil, %edi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

