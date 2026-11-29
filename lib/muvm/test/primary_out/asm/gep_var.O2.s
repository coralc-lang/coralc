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
	subq	$64, %rsp
# %bb.0:
.LBB1_3:
	leaq	-64(%rbp), %rsi
	movq	%rsi, %r8
	movq	%rdi, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	$1, (%r8)
	leaq	-40(%rbp), %rsi
	movq	$2, (%rsi)
	movl	$2, %eax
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

