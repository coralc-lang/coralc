	.att_syntax
	.file "muvm"

	.text
	.globl	ma                              # -- Begin function ma
	.p2align	4
	.type	ma,@function
ma:                                     # @ma
	.cfi_startproc
# %bb.0:
.LBB2_4:
	leaq	arr(%rip), %r11
	movq	%r11, %rsi
	movq	(%rsi), %r8
	leaq	arr(%rip), %r11
	leaq	8(%r11), %rsi
	xorl	%r9d, %r9d
	movq	%rsi, %rcx
# %bb.1:
.LBB2_5:
	cmpq	%rdi, %r9
	jb	.LBB2_6
# %bb.3:
.LBB2_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB2_6:
	movq	%r8, (%rcx)
	leaq	1(%r9), %rax
	leaq	64(%rcx), %rdx
	movq	%rax, %r9
	movq	%rdx, %rcx
	jmp	.LBB2_5
.Lfunc_end2:
	.size	ma, .Lfunc_end2-ma
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	arr,@object
	.globl	arr
arr:
	.zero 512
	.size	arr, .-arr


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

