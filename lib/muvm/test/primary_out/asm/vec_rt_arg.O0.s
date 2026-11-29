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
	subq	$256, %rsp
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %rsi
	leaq	-256(%rbp), %rdi
	movq	%r8, (%rsi)
	leaq	-120(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-112(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-104(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-96(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-88(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-80(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-72(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-64(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-56(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-48(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-40(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-32(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-24(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-16(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-8(%rbp), %rax
	movq	%r8, (%rax)
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	$16, %r8
	jl	.LBB1_5
# %bb.4:
.LBB1_7:
	movq	(%rdi), %rsi
	leaq	-136(%rbp), %rdi
	movq	(%rdi), %rdi
	leaq	(%rsi,%rdi,1), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movq	%rsi, %r9
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %r9
	imulq	$3, %r9
	movq	%rdi, %rax
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%r9, (%rax)
# %bb.3:
.LBB1_6:
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

