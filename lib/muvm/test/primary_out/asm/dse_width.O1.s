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
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rdi
	movq	$111, -16(%rbp)
	movl	$7, -16(%rbp)
	movq	-16(%rbp), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function


	.text
	.globl	g                               # -- Begin function g
	.p2align	4
	.type	g,@function
g:                                      # @g
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB12_14:
	leaq	-16(%rbp), %rdi
	movl	$7, -16(%rbp)
	movq	$222, -16(%rbp)
	movq	-16(%rbp), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end12:
	.size	g, .Lfunc_end12-g
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

