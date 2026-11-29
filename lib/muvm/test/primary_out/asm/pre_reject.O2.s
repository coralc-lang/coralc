	.att_syntax
	.file "muvm"

	.text
	.globl	unsafe_div                      # -- Begin function unsafe_div
	.p2align	4
	.type	unsafe_div,@function
unsafe_div:                             # @unsafe_div
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rsi, %r9
	movl	%edx, %eax
# %bb.0:
.LBB1_5:
	testl	%eax, %eax
	jne	.LBB1_6
# %bb.2:
.LBB1_7:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %rsi
	addq	$2, %rsi
	movq	%rsi, %rax
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_6:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %rdi
	addq	$1, %rdi
	movq	%rdi, %rax
	jmp	.LBB1_8
.Lfunc_end1:
	.size	unsafe_div, .Lfunc_end1-unsafe_div
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

