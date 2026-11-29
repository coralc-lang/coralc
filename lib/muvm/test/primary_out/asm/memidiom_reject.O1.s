	.att_syntax
	.file "muvm"

	.text
	.globl	overlap                         # -- Begin function overlap
	.p2align	4
	.type	overlap,@function
overlap:                                # @overlap
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	%rdi, %r9
	movq	%r8, %r11
	addq	%r11, %r9
	movq	$7, (%r9)
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_5
.Lfunc_end1:
	.size	overlap, .Lfunc_end1-overlap
	.cfi_endproc
                                        # -- End function


	.text
	.globl	stride2                         # -- Begin function stride2
	.p2align	4
	.type	stride2,@function
stride2:                                # @stride2
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB20_24:
	xorl	%r9d, %r9d
# %bb.1:
.LBB20_25:
	cmpq	%r8, %r9
	jb	.LBB20_26
# %bb.3:
.LBB20_27:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB20_26:
	movq	%rdi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	leaq	(%r9,%r9,1), %rax
	movq	%rax, %r11
	addq	%r11, %rcx
	movb	%sil, (%rcx)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB20_25
.Lfunc_end20:
	.size	stride2, .Lfunc_end20-stride2
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

