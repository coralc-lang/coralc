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
	cmpq	$5, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	$10, %rdi
	setb	%sil
	movzbl	%sil, %esi
	testq	%rdi, %rdi
	setg	%dil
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

