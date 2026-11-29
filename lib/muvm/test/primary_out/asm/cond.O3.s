	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
# %bb.0:
.LBB1_4:
	testq	%r8, %r8
	je	.Lphi1_12_f
	jmp	.LBB1_5
.Lphi1_12_f:
	xorl	%eax, %eax
# %bb.2:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	leaq	7(%rsi), %rdi
	imulq	$3, %rdi
	movq	%rdi, %rax
	jmp	.LBB1_7
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

