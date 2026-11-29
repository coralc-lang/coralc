	.att_syntax
	.file "muvm"

	.text
	.globl	unsafe_div                      # -- Begin function unsafe_div
	.p2align	4
	.type	unsafe_div,@function
unsafe_div:                             # @unsafe_div
	.cfi_startproc
	movq	%rsi, %r9
	movq	%rdi, %rsi
	movl	%edx, %edi
# %bb.0:
.LBB1_5:
	movq	%rsi, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %r8
	leaq	1(%r8), %rsi
	addq	$2, %r8
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	unsafe_div, .Lfunc_end1-unsafe_div
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

