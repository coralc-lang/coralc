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
.LBB1_2:
	leaq	-128(%rbp), %rdi
	leaq	-192(%rbp), %rsi
	leaq	-320(%rbp), %r8
	leaq	-384(%rbp), %r9
	xorl	%eax, %eax
# %bb.1:
.LBB1_3:
	cmpq	$16, %rax
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %rcx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	movq	%r8, %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	movq	%rsi, %rcx
	movq	%rax, %r11
	imulq	$4, %r11
	addq	%r11, %rcx
	movl	(%rcx), %ecx
	movq	%r9, %rdx
	movq	%rax, %r11
	imulq	$4, %r11
	addq	%r11, %rdx
	movl	%ecx, (%rdx)
# %bb.3:
.LBB1_5:
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	jmp	.LBB1_3
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

