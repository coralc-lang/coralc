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
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rsi
	movq	%r8, %r10
	movq	%rsi, %r8
	movq	%rsi, %r11
	subq	$16, %rsp
	movq	%rax, 0(%rsp)
	movq	%r10, %rax
	movq	%r11, %rax
	movq	0(%rsp), %r8
	addq	$16, %rsp
# %bb.1:
.LBB1_6:
	cmpq	$10, %rdi
	jl	.LBB1_6
# %bb.2:
.LBB1_7:
	movq	(%rax), %rcx
	movl	%ecx, %eax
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

