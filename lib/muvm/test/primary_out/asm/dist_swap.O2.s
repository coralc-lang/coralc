	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$128, %rsp
# %bb.0:
.LBB1_2:
	leaq	-32(%rbp), %r8
	leaq	-64(%rbp), %rax
	leaq	-96(%rbp), %rsi
	leaq	-128(%rbp), %rdi
	movq	$10, -64(%rbp)
	movq	$1, -32(%rbp)
	movq	$20, -56(%rbp)
	movq	$2, -24(%rbp)
	movq	$11, -96(%rbp)
	movq	$30, -128(%rbp)
	movq	$12, -88(%rbp)
	movq	$40, -120(%rbp)
	movl	$54, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

