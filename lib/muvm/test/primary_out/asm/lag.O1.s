	.att_syntax
	.file "muvm"

	.text
	.globl	lag                             # -- Begin function lag
	.p2align	4
	.type	lag,@function
lag:                                    # @lag
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	$7, %r9
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	imulq	$8, %r8, %rcx
	leaq	-1(%r8), %rax
	imulq	$8, %rax, %rdx
	movq	%rdi, %rax
	movq	%rcx, %r11
	addq	%r11, %rax
	movq	%rdi, %rcx
	movq	%rdx, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	addq	$1, %rcx
	movq	%rcx, (%rax)
	leaq	(%r9,%rcx,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB1_5
.Lfunc_end1:
	.size	lag, .Lfunc_end1-lag
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

