	.att_syntax
	.file "muvm"

	.text
	.globl	countup                         # -- Begin function countup
	.p2align	4
	.type	countup,@function
countup:                                # @countup
	.cfi_startproc
# %bb.0:
.LBB1_2:
	xorl	%edi, %edi
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_3:
	leaq	42(%r8), %r9
	leaq	1(%rdi), %rsi
	cmpq	$10, %rdi
	jge	.LBB1_4
	movq	%rsi, %rdi
	movq	%r9, %r8
	jmp	.LBB1_3
# %bb.2:
.LBB1_4:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	countup, .Lfunc_end1-countup
	.cfi_endproc
                                        # -- End function


	.text
	.globl	negstep                         # -- Begin function negstep
	.p2align	4
	.type	negstep,@function
negstep:                                # @negstep
	.cfi_startproc
# %bb.0:
.LBB20_22:
	movq	$10, %rdi
	xorl	%r8d, %r8d
# %bb.1:
.LBB20_23:
	leaq	7(%r8), %r9
	leaq	-1(%rdi), %rsi
	testq	%rdi, %rdi
	jle	.LBB20_24
	movq	%rsi, %rdi
	movq	%r9, %r8
	jmp	.LBB20_23
# %bb.2:
.LBB20_24:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end20:
	.size	negstep, .Lfunc_end20-negstep
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

