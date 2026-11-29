	.att_syntax
	.file "muvm"

	.text
	.globl	clob                            # -- Begin function clob
	.p2align	4
	.type	clob,@function
clob:                                   # @clob
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$8, %rsp
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	leaq	-8(%rdi), %r9
	xorl	%eax, %eax
	movq	$7, %r12
	movq	%rdi, %rcx
	movq	%r9, %rdx
	movq	%rsi, %rbx
# %bb.1:
.LBB1_6:
	cmpq	%r8, %rax
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	movq	%r12, %rax
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	movq	(%rdx), %r13
	leaq	1(%r13), %r14
	movq	%r14, (%rcx)
	movq	(%rbx), %r13
	addq	$3, %r13
	movq	%r13, (%rbx)
	leaq	(%r12,%r14,1), %r13
	leaq	1(%rax), %r12
	leaq	64(%rcx), %r14
	leaq	64(%rdx), %r15
	leaq	64(%rbx), %r10
	movq	%r10, -48(%rbp)
	movq	%r12, %rax
	movq	%r13, %r12
	movq	%r14, %rcx
	movq	%r15, %rdx
	movq	-48(%rbp), %rbx
	jmp	.LBB1_6
.Lfunc_end1:
	.size	clob, .Lfunc_end1-clob
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

