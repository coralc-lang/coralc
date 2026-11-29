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
	pushq	%rbx
	.cfi_offset %rbx, -24
	subq	$136, %rsp
# %bb.0:
.LBB1_2:
	leaq	-136(%rbp), %rdi
	movq	$1, (%rdi)
	leaq	-128(%rbp), %rsi
	movq	$2, (%rsi)
	leaq	-120(%rbp), %rsi
	movq	$3, (%rsi)
	leaq	-112(%rbp), %rsi
	movq	$4, (%rsi)
	leaq	-104(%rbp), %rsi
	movq	$5, (%rsi)
	leaq	-96(%rbp), %rsi
	movq	$6, (%rsi)
	leaq	-88(%rbp), %rsi
	movq	$7, (%rsi)
	leaq	-80(%rbp), %rsi
	movq	$8, (%rsi)
	leaq	-72(%rbp), %rsi
	movq	$9, (%rsi)
	leaq	-64(%rbp), %rsi
	movq	$10, (%rsi)
	leaq	-56(%rbp), %rsi
	movq	$11, (%rsi)
	leaq	-48(%rbp), %rsi
	movq	$12, (%rsi)
	leaq	-40(%rbp), %rsi
	movq	$13, (%rsi)
	leaq	-32(%rbp), %rsi
	movq	$14, (%rsi)
	leaq	-24(%rbp), %rsi
	movq	$15, (%rsi)
	leaq	-16(%rbp), %rsi
	movq	$16, (%rsi)
	leaq	-128(%rbp), %rsi
	movq	(%rsi), %rsi
	leaq	1(%rsi), %r9
	leaq	-64(%rbp), %rsi
	movups	(%rsi), %xmm0
	movq	%xmm0, %r8
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rsi
	addq	$3, %r9
	leaq	4(%r9), %rcx
	leaq	-48(%rbp), %r9
	movups	(%r9), %xmm0
	movq	%xmm0, %rax
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r9
	addq	$5, %rcx
	leaq	6(%rcx), %rbx
	leaq	-32(%rbp), %rcx
	movups	(%rcx), %xmm0
	movq	%xmm0, %rdx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rcx
	addq	$7, %rbx
	addq	$8, %rbx
	addq	$9, %rbx
	addq	%r8, %rbx
	addq	%rsi, %rbx
	addq	%rax, %rbx
	addq	%r9, %rbx
	leaq	(%rbx,%rdx,1), %rsi
	addq	%rcx, %rsi
	leaq	-16(%rbp), %rdi
	movq	(%rdi), %rdi
	leaq	(%rsi,%rdi,1), %rax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

