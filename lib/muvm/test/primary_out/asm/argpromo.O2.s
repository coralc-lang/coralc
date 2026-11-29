	.att_syntax
	.file "muvm"

	.text
	.globl	deref                           # -- Begin function deref
	.p2align	4
	.type	deref,@function
deref:                                  # @deref
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	shl	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	deref, .Lfunc_end1-deref
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sum2                            # -- Begin function sum2
	.p2align	4
	.type	sum2,@function
sum2:                                   # @sum2
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB8_11:
	leaq	(%rsi,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	sum2, .Lfunc_end8-sum2
	.cfi_endproc
                                        # -- End function


	.text
	.globl	kept                            # -- Begin function kept
	.p2align	4
	.type	kept,@function
kept:                                   # @kept
	.cfi_startproc
# %bb.0:
.LBB15_17:
	movq	(%rdi), %rax
	movq	$9, (%rdi)
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	kept, .Lfunc_end15-kept
	.cfi_endproc
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.type	use,@function
use:                                    # @use
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB22_23:
	leaq	-16(%rbp), %rdi
	movq	$9, (%rdi)
	movq	$85, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	use, .Lfunc_end22-use
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

