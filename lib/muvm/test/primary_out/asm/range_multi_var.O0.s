	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
	cmpq	$5, %rsi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$7, %rsi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setl	%dil
	movzbl	%dil, %edi
	andl	%esi, %r8d
	andl	%edi, %r8d
	movl	%r8d, %edi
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

