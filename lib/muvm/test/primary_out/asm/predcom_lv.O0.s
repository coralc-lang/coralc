	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
	movq	$1, %rax
# %bb.1:
.LBB1_6:
	movq	%rsi, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	cmpq	%rdi, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	movq	%r8, %rdx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	$0, (%rdx)
	movq	%rsi, %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	leaq	1(%r9), %rcx
	leaq	1(%rax), %rdx
	movq	%rcx, %r9
	movq	%rdx, %rax
	jmp	.LBB1_6
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

