	.att_syntax
	.file "muvm"

	.text
	.globl	clob                            # -- Begin function clob
	.p2align	4
	.type	clob,@function
clob:                                   # @clob
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	.cfi_def_cfa_offset 24
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
	movq	$7, %rax
# %bb.1:
.LBB1_6:
	cmpq	%r8, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	imulq	$8, %r9, %rcx
	leaq	-1(%r9), %rdx
	imulq	$8, %rdx
	movq	%rdi, %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	%rdi, %r12
	movq	%rdx, %r11
	addq	%r11, %r12
	movq	(%r12), %rdx
	addq	$1, %rdx
	movq	%rdx, (%rbx)
	movq	%rsi, %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	(%rbx), %rcx
	addq	$3, %rcx
	movq	%rcx, (%rbx)
	leaq	(%rax,%rdx,1), %rcx
	leaq	1(%r9), %rax
	movq	%rax, %r9
	movq	%rcx, %rax
	jmp	.LBB1_6
.Lfunc_end1:
	.size	clob, .Lfunc_end1-clob
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

