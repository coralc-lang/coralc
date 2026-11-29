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
	subq	$384, %rsp
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %rdi
	leaq	-256(%rbp), %rsi
	leaq	-384(%rbp), %r8
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_4:
	cmpq	$16, %r9
	jl	.LBB1_5
# %bb.4:
.LBB1_7:
	movq	(%r8), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movq	%rdi, %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	(%rax), %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	addq	%rcx, %rax
	movq	%r8, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	%rax, (%rcx)
# %bb.3:
.LBB1_6:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

