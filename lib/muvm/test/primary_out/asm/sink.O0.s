	.att_syntax
	.file "muvm"

	.text
	.globl	edge                            # -- Begin function edge
	.p2align	4
	.type	edge,@function
edge:                                   # @edge
	.cfi_startproc
	movq	%rsi, %r8
# %bb.0:
.LBB1_4:
	movq	%rdi, %rsi
	imulq	%r8, %rsi
	addq	$1, %rdi
# %bb.1:
.LBB1_5:
	leaq	(%rdi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	edge, .Lfunc_end1-edge
	.cfi_endproc
                                        # -- End function


	.text
	.globl	inblock                         # -- Begin function inblock
	.p2align	4
	.type	inblock,@function
inblock:                                # @inblock
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB12_15:
	addq	$1, %rsi
	movq	(%rdi), %rdi
	leaq	(%rsi,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end12:
	.size	inblock, .Lfunc_end12-inblock
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

