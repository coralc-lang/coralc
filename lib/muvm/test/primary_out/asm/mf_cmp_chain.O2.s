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
	cmpq	$10, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$5, %rdi
	setg	%dil
	movzbl	%dil, %edi
	andl	%edi, %esi
	testl	%esi, %esi
	jne	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

