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
	subq	$192, %rsp
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %r9
	leaq	-128(%rbp), %r8
	leaq	-192(%rbp), %rdi
	movq	(%r9), %rsi
	movq	(%r8), %rax
	addq	%rax, %rsi
	movq	%rsi, (%rdi)
	leaq	-48(%rbp), %r9
	movq	(%r9), %r9
	leaq	-112(%rbp), %r8
	movq	(%r8), %r8
	addq	%r8, %r9
	leaq	-176(%rbp), %rdi
	movq	%r9, (%rdi)
	movq	%rsi, %rax
	movq	%rbp, %rsp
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

