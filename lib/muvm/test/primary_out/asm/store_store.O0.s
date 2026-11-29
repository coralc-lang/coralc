	.att_syntax
	.file "muvm"

	.text
	.globl	ss                              # -- Begin function ss
	.p2align	4
	.type	ss,@function
ss:                                     # @ss
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_6:
	cmpq	%r8, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB1_6
.Lfunc_end1:
	.size	ss, .Lfunc_end1-ss
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

