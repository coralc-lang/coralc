	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	movq	%rsi, %r9
# %bb.0:
.LBB1_4:
	addq	$7, %rdi
	testq	%r9, %r9
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	leaq	1(%rdi), %r8
	movq	%r8, %rax
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	leaq	(%rdi,%rdi,2), %rsi
	movq	%rsi, %rax
	jmp	.LBB1_7
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

