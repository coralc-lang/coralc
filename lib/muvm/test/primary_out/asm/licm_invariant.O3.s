	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movl	$252, %eax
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
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %r8
	shl	$1, %r8
	leaq	(%rsi,%r8,1), %rdi
	leaq	(%rsi,%rdi,1), %r8
	leaq	(%rsi,%r8,1), %rdi
	leaq	(%rsi,%rdi,1), %r8
	leaq	(%rsi,%r8,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	invariant_square, .Lfunc_end7-invariant_square
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

