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
	leaq	-64(%rbp), %rsi
	leaq	-128(%rbp), %rdi
	movups	(%rsi), %xmm0
	movups	%xmm0, (%rdi)
	leaq	-48(%rbp), %r8
	movups	(%r8), %xmm0
	leaq	-112(%rbp), %r8
	movups	%xmm0, (%r8)
	leaq	-32(%rbp), %r8
	movups	(%r8), %xmm0
	leaq	-96(%rbp), %r8
	movups	%xmm0, (%r8)
	leaq	-16(%rbp), %rsi
	movups	(%rsi), %xmm0
	leaq	-80(%rbp), %rdi
	movups	%xmm0, (%rdi)
	xorl	%eax, %eax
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

