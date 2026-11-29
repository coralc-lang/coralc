	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
	addq	$7, %rsi
	testq	%rdi, %rdi
	setne	%dil
	movzbl	%dil, %edi
	leaq	(%rsi,%rsi,2), %r8
	addq	$1, %rsi
	movq	%rsi, %rax
	movq	%r8, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

