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
	subq	$96, %rsp
# %bb.0:
.LBB1_2:
	leaq	-96(%rbp), %rdi
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$3, %rsi
	jl	.LBB1_4
# %bb.7:
.LBB1_9:
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_5:
# %bb.4:
.LBB1_6:
	movq	%rdi, %r9
	movq	%rsi, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %rax
	addq	$1, %rax
	movq	%rax, (%r9)
# %bb.5:
.LBB1_7:
	addq	$1, %r8
	cmpq	$4, %r8
	jl	.LBB1_5
# %bb.6:
.LBB1_8:
	leaq	1(%rsi), %r9
	movq	%r9, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

