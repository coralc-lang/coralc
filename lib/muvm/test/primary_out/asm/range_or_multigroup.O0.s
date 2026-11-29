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
	setl	%al
	movzbl	%al, %eax
	cmpq	$7, %rdi
	sete	%r9b
	movzbl	%r9b, %r9d
	cmpq	$10, %rdi
	setg	%r8b
	movzbl	%r8b, %r8d
	cmpq	$20, %rdi
	setg	%sil
	movzbl	%sil, %esi
	cmpq	$30, %rdi
	setg	%dil
	movzbl	%dil, %edi
	orl	%r9d, %eax
	orl	%r8d, %eax
	orl	%esi, %eax
	orl	%edi, %eax
	movl	%eax, %edi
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

