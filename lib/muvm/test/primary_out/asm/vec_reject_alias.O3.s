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
	movq	%rdi, %r9
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %rdi
	leaq	-256(%rbp), %r8
	movups	(%rdi), %xmm0
	movups	%xmm0, (%r8)
	movq	%rdi, %rsi
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rsi
	movq	$0, (%rsi)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-240(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-224(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-208(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-192(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-176(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-160(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-144(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$0, (%rsi)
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

