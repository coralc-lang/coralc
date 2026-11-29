	.att_syntax
	.file "muvm"

	.text
	.globl	diviv                           # -- Begin function diviv
	.p2align	4
	.type	diviv,@function
diviv:                                  # @diviv
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	$1, %r9
# %bb.1:
.LBB1_5:
	imulq	$8, %r8, %rdx
	movq	%rsi, %rcx
	movq	%rdx, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	cmpq	%rdi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	imulq	$8, %r9, %rax
	movq	%rsi, %rdx
	movq	%rax, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	leaq	1(%r8), %rax
	leaq	1(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB1_5
.Lfunc_end1:
	.size	diviv, .Lfunc_end1-diviv
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

