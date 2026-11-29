	.att_syntax
	.file "muvm"

	.text
	.globl	arrcpy                          # -- Begin function arrcpy
	.p2align	4
	.type	arrcpy,@function
arrcpy:                                 # @arrcpy
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpq	$64, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	%rdi, %r9
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	%rsi, %rax
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	(%rax), %rax
	movq	%rax, (%r9)
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_5
.Lfunc_end1:
	.size	arrcpy, .Lfunc_end1-arrcpy
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

