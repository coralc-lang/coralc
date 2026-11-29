	.att_syntax
	.file "muvm"

	.text
	.globl	ma                              # -- Begin function ma
	.p2align	4
	.type	ma,@function
ma:                                     # @ma
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB2_4:
	xorl	%r9d, %r9d
	movq	$1, %rax
# %bb.1:
.LBB2_5:
	imulq	$8, %r9, %rbx
	leaq	arr(%rip), %rdx
	movq	%rbx, %r11
	addq	%r11, %rdx
	movq	(%rdx), %rdx
	cmpq	%rdi, %r9
	jb	.LBB2_6
# %bb.3:
.LBB2_7:
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB2_6:
	imulq	$8, %rax, %rcx
	leaq	arr(%rip), %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	%rdx, (%rbx)
	leaq	1(%r9), %rcx
	leaq	1(%rax), %rdx
	movq	%rcx, %r9
	movq	%rdx, %rax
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

