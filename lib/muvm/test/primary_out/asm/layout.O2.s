	.att_syntax
	.file "muvm"

	.text
	.globl	classify                        # -- Begin function classify
	.p2align	4
	.type	classify,@function
classify:                               # @classify
	.cfi_startproc
	movq	%rsi, %r9
# %bb.0:
.LBB1_4:
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	$3, %r10
	divq	%r10
	movq	%rdx, %rax
	leaq	(%rdi,%r9,1), %rsi
	testq	%rax, %rax
	jne	.LBB1_6
	movq	%rsi, %rax
	jmp	.LBB1_8
# %bb.1:
.LBB1_6:
	cmpq	$1, %rax
	jne	.Lphi1_19_f
	jmp	.LBB1_7
.Lphi1_19_f:
	movq	%rdi, %rax
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	movq	%rdi, %r8
	subq	%r9, %r8
	movq	%r8, %rax
	jmp	.LBB1_8
.Lfunc_end1:
	.size	classify, .Lfunc_end1-classify
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB25_26:
	movl	$33, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end25:
	.size	main, .Lfunc_end25-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

