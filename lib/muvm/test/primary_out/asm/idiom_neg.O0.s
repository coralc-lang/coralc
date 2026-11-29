	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	movq	%rdi, %rsi
# %bb.0:
.LBB1_3:
	movl	%esi, %edi
	shl	$8, %edi
	movl	%esi, %r8d
	shr	$16, %r8d
	orl	%r8d, %edi
	leaq	0(%rsi), %r8
	leaq	1(%rsi), %r9
	cmpq	$5, %rsi
	setl	%sil
	movzbl	%sil, %esi
	movq	%r9, %rax
	movq	%r8, %r11
	testq	%rsi, %rsi
	cmovne	%r11, %rax
	addl	%eax, %edi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

