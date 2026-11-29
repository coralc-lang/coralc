	.att_syntax
	.file "muvm"

	.text
	.globl	same_text                       # -- Begin function same_text
	.p2align	4
	.type	same_text,@function
same_text:                              # @same_text
	.cfi_startproc
	movq	%rdi, %r10
	movl	%esi, %edi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
	addq	$1, %rsi
	testl	%edi, %edi
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	movq	%rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	same_text, .Lfunc_end1-same_text
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sibling_blocks                  # -- Begin function sibling_blocks
	.p2align	4
	.type	sibling_blocks,@function
sibling_blocks:                         # @sibling_blocks
	.cfi_startproc
	movl	%esi, %r8d
# %bb.0:
.LBB14_17:
	leaq	7(%rdi), %rsi
	testl	%r8d, %r8d
	jne	.LBB14_18
# %bb.2:
.LBB14_19:
	addq	$8, %rdi
	leaq	(%rdi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB14_18:
	movq	%rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	sibling_blocks, .Lfunc_end14-sibling_blocks
	.cfi_endproc
                                        # -- End function


	.text
	.globl	block_local                     # -- Begin function block_local
	.p2align	4
	.type	block_local,@function
block_local:                            # @block_local
	.cfi_startproc
# %bb.0:
.LBB30_32:
	leaq	3(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end30:
	.size	block_local, .Lfunc_end30-block_local
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

