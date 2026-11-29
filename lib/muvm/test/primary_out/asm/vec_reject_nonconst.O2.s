	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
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
	subq	$256, %rsp
# %bb.0:
.LBB1_3:
	xorl	%r9d, %r9d
	leaq	-144(%rbp), %rax
	leaq	-272(%rbp), %rcx
# %bb.1:
.LBB1_4:
	cmpq	%rdi, %r9
	jl	.LBB1_5
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	leaq	-16(%rbp), %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	leaq	1(%r9), %rdx
	leaq	8(%rax), %rbx
	leaq	8(%rcx), %r12
	movq	%rdx, %r9
	movq	%rbx, %rax
	movq	%r12, %rcx
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

