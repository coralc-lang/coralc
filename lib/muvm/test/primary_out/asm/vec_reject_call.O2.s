	.att_syntax
	.file "muvm"

	.text
	.globl	side                            # -- Begin function side
	.p2align	4
	.type	side,@function
side:                                   # @side
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	side, .Lfunc_end1-side
	.cfi_endproc
                                        # -- End function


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
# %bb.0:
.LBB5_6:
	leaq	-128(%rbp), %rsi
	leaq	-256(%rbp), %rdi
	movups	(%rsi), %xmm1
	movq	$1, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	movups	%xmm2, (%rdi)
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-240(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-224(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-208(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-192(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-176(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-160(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm2
	paddq	%xmm0, %xmm2
	leaq	-144(%rbp), %r11
	movups	%xmm2, (%r11)
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end5:
	.size	f, .Lfunc_end5-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

