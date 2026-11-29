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
	leaq	-128(%rbp), %r8
	leaq	-256(%rbp), %rsi
	leaq	-384(%rbp), %rdi
	movq	$1, (%r8)
	leaq	-120(%rbp), %r9
	movq	$2, (%r9)
	leaq	-112(%rbp), %r9
	movq	$3, (%r9)
	leaq	-104(%rbp), %r9
	movq	$4, (%r9)
	leaq	-96(%rbp), %r9
	movq	$5, (%r9)
	leaq	-88(%rbp), %r9
	movq	$6, (%r9)
	leaq	-80(%rbp), %r9
	movq	$7, (%r9)
	leaq	-72(%rbp), %r9
	movq	$8, (%r9)
	leaq	-64(%rbp), %r9
	movq	$9, (%r9)
	leaq	-56(%rbp), %r9
	movq	$10, (%r9)
	leaq	-48(%rbp), %r9
	movq	$11, (%r9)
	leaq	-40(%rbp), %r9
	movq	$12, (%r9)
	leaq	-32(%rbp), %r9
	movq	$13, (%r9)
	leaq	-24(%rbp), %r9
	movq	$14, (%r9)
	leaq	-16(%rbp), %r9
	movq	$15, (%r9)
	leaq	-8(%rbp), %r9
	movq	$16, (%r9)
	movq	$10, (%rsi)
	leaq	-248(%rbp), %r9
	movq	$20, (%r9)
	leaq	-240(%rbp), %r9
	movq	$30, (%r9)
	leaq	-232(%rbp), %r9
	movq	$40, (%r9)
	leaq	-224(%rbp), %r9
	movq	$50, (%r9)
	leaq	-216(%rbp), %r9
	movq	$60, (%r9)
	leaq	-208(%rbp), %r9
	movq	$70, (%r9)
	leaq	-200(%rbp), %r9
	movq	$80, (%r9)
	leaq	-192(%rbp), %r9
	movq	$90, (%r9)
	leaq	-184(%rbp), %r9
	movq	$100, (%r9)
	leaq	-176(%rbp), %r9
	movq	$110, (%r9)
	leaq	-168(%rbp), %r9
	movq	$120, (%r9)
	leaq	-160(%rbp), %r9
	movq	$130, (%r9)
	leaq	-152(%rbp), %r9
	movq	$140, (%r9)
	leaq	-144(%rbp), %r9
	movq	$150, (%r9)
	leaq	-136(%rbp), %r9
	movq	$160, (%r9)
	movq	$11, (%rdi)
	leaq	-120(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-248(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-376(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-104(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-232(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-360(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-88(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-216(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-344(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-72(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-200(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-328(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-56(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-184(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-312(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-40(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-168(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-296(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-24(%rbp), %r9
	movups	(%r9), %xmm0
	leaq	-152(%rbp), %r9
	movups	(%r9), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-280(%rbp), %r9
	movups	%xmm2, (%r9)
	leaq	-8(%rbp), %r8
	movq	(%r8), %r8
	leaq	-136(%rbp), %rsi
	movq	(%rsi), %rsi
	addq	%rsi, %r8
	leaq	-264(%rbp), %rdi
	movq	%r8, (%rdi)
	leaq	11(%r8), %rax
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

