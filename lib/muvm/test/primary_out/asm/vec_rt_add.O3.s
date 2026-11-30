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
	movq	$1, -128(%rbp)
	movq	$2, -120(%rbp)
	movq	$3, -112(%rbp)
	movq	$4, -104(%rbp)
	movq	$5, -96(%rbp)
	movq	$6, -88(%rbp)
	movq	$7, -80(%rbp)
	movq	$8, -72(%rbp)
	movq	$9, -64(%rbp)
	movq	$10, -56(%rbp)
	movq	$11, -48(%rbp)
	movq	$12, -40(%rbp)
	movq	$13, -32(%rbp)
	movq	$14, -24(%rbp)
	movq	$15, -16(%rbp)
	movq	$16, -8(%rbp)
	movq	$10, -256(%rbp)
	movq	$20, -248(%rbp)
	movq	$30, -240(%rbp)
	movq	$40, -232(%rbp)
	movq	$50, -224(%rbp)
	movq	$60, -216(%rbp)
	movq	$70, -208(%rbp)
	movq	$80, -200(%rbp)
	movq	$90, -192(%rbp)
	movq	$100, -184(%rbp)
	movq	$110, -176(%rbp)
	movq	$120, -168(%rbp)
	movq	$130, -160(%rbp)
	movq	$140, -152(%rbp)
	movq	$150, -144(%rbp)
	movq	$160, -136(%rbp)
	movq	$11, -384(%rbp)
	leaq	-120(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-248(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-376(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-104(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-232(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-360(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-88(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-216(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-344(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-72(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-200(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-328(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-56(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-184(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-312(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-40(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-168(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-296(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-24(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-152(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm0, %xmm2
	paddq	%xmm1, %xmm2
	leaq	-280(%rbp), %r11
	movups	%xmm2, (%r11)
	movq	-8(%rbp), %r8
	movq	-136(%rbp), %rsi
	addq	%rsi, %r8
	movq	%r8, -264(%rbp)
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

