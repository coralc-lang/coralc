	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB1_2:
	movq	$6, %rdi
	call	invariant_square
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function


	.text
	.globl	invariant_square                # -- Begin function invariant_square
	.p2align	4
	.type	invariant_square,@function
invariant_square:                       # @invariant_square
	.cfi_startproc
# %bb.0:
.LBB7_9:
	xorl	%esi, %esi
	xorl	%r8d, %r8d
# %bb.1:
.LBB7_10:
	cmpq	$7, %rsi
	jl	.LBB7_11
# %bb.3:
.LBB7_12:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB7_11:
	movq	%rdi, %rcx
	imulq	%rdi, %rcx
	leaq	1(%rsi), %r9
	leaq	(%r8,%rcx,1), %rax
	movq	%r9, %rsi
	movq	%rax, %r8
	jmp	.LBB7_10
.Lfunc_end7:
	.size	invariant_square, .Lfunc_end7-invariant_square
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

