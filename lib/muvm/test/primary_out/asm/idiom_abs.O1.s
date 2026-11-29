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
	subq	$10, %rdi
	testq	%rdi, %rdi
	setl	%sil
	movzbl	%sil, %esi
	movq	%rdi, %r8
	negq	%r8
	movq	%rdi, %r9
	movq	%r8, %r11
	testq	%rsi, %rsi
	cmovne	%r11, %r9
	movl	%r9d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

