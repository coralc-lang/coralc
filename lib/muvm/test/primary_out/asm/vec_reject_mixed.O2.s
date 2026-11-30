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
	leaq	-128(%rbp), %rsi
	leaq	-192(%rbp), %r9
	leaq	-320(%rbp), %rdi
	leaq	-384(%rbp), %r8
	movups	(%rsi), %xmm0
	movups	%xmm0, (%rdi)
	movups	(%r9), %xmm0
	movups	%xmm0, (%r8)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-304(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-288(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-176(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-368(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-272(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-256(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-160(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-352(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-240(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-224(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-144(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-336(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm0
	leaq	-208(%rbp), %r11
	movups	%xmm0, (%r11)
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

