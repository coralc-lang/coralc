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
	cmpq	%r8, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	testq	%rdi, %rdi
	setg	%dil
	movzbl	%dil, %edi
	andl	%r8d, %esi
	andl	%edi, %esi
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

