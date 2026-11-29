	.att_syntax
	.file "muvm"

	.text
	.globl	strided                         # -- Begin function strided
	.p2align	4
	.type	strided,@function
strided:                                # @strided
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	%rdi, %r9
	movq	%rsi, %rax
# %bb.1:
.LBB1_5:
	cmpq	$64, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	(%rax), %rcx
	movq	%rcx, (%r9)
	leaq	1(%r8), %rcx
	leaq	16(%r9), %rdx
	leaq	8(%rax), %rbx
	movq	%rcx, %r8
	movq	%rdx, %r9
	movq	%rbx, %rax
	jmp	.LBB1_5
.Lfunc_end1:
	.size	strided, .Lfunc_end1-strided
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

