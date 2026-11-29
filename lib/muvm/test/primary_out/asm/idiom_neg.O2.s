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
	movl	%edi, %esi
	shl	$8, %esi
	movl	%edi, %r8d
	shr	$16, %r8d
	orl	%r8d, %esi
	leaq	1(%rdi), %rax
	cmpq	$5, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	movq	%rax, %r9
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %r9
	leal	(%rsi,%r9,1), %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

