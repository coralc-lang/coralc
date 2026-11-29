	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$128, %rsp
# %bb.0:
.LBB1_2:
	leaq	-128(%rbp), %rdi
	xorl	%esi, %esi
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_3:
	cmpq	$16, %rsi
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	movq	%r8, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %r9
	movq	%rsi, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %rax
	leaq	(%r8,%rax,1), %r9
# %bb.3:
.LBB1_5:
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB1_3
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

