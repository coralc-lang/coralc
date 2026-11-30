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
	subq	$1792, %rsp
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	leaq	-128(%rbp), %rsi
	leaq	-256(%rbp), %rdi
	movq	%r8, %r10
	movq	%r10, %xmm1
	punpcklqdq	%xmm1, %xmm1
	movups	%xmm1, (%rsi)
	leaq	-112(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-96(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-80(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-64(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-48(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-32(%rbp), %r11
	movups	%xmm1, (%r11)
	leaq	-16(%rbp), %r11
	movups	%xmm1, (%r11)
	movq	$3, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movaps	%xmm1, %xmm15
	movups	%xmm15, -448(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -432(%rbp)
	movq	-448(%rbp), %r10
	movq	-432(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -416(%rbp)
	movq	-440(%rbp), %r10
	movq	-424(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -408(%rbp)
	movups	-416(%rbp), %xmm2
	movq	%xmm2, %r8
	movups	%xmm2, (%rdi)
	movaps	%xmm1, %xmm15
	movups	%xmm15, -640(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -624(%rbp)
	movq	-640(%rbp), %r10
	movq	-624(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -608(%rbp)
	movq	-632(%rbp), %r10
	movq	-616(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -600(%rbp)
	movups	-608(%rbp), %xmm2
	leaq	-240(%rbp), %r11
	movups	%xmm2, (%r11)
	movaps	%xmm1, %xmm15
	movups	%xmm15, -832(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -816(%rbp)
	movq	-832(%rbp), %r10
	movq	-816(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -800(%rbp)
	movq	-824(%rbp), %r10
	movq	-808(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -792(%rbp)
	movups	-800(%rbp), %xmm2
	leaq	-224(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -1024(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -1008(%rbp)
	movq	-1024(%rbp), %r10
	movq	-1008(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -992(%rbp)
	movq	-1016(%rbp), %r10
	movq	-1000(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -984(%rbp)
	movups	-992(%rbp), %xmm2
	leaq	-208(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-64(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -1216(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -1200(%rbp)
	movq	-1216(%rbp), %r10
	movq	-1200(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1184(%rbp)
	movq	-1208(%rbp), %r10
	movq	-1192(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1176(%rbp)
	movups	-1184(%rbp), %xmm2
	leaq	-192(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-48(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -1408(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -1392(%rbp)
	movq	-1408(%rbp), %r10
	movq	-1392(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1376(%rbp)
	movq	-1400(%rbp), %r10
	movq	-1384(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1368(%rbp)
	movups	-1376(%rbp), %xmm2
	leaq	-176(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-32(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -1600(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -1584(%rbp)
	movq	-1600(%rbp), %r10
	movq	-1584(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1568(%rbp)
	movq	-1592(%rbp), %r10
	movq	-1576(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1560(%rbp)
	movups	-1568(%rbp), %xmm2
	leaq	-160(%rbp), %r11
	movups	%xmm2, (%r11)
	leaq	-16(%rbp), %r11
	movups	(%r11), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -1792(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -1776(%rbp)
	movq	-1792(%rbp), %r10
	movq	-1776(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1760(%rbp)
	movq	-1784(%rbp), %r10
	movq	-1768(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -1752(%rbp)
	movups	-1760(%rbp), %xmm2
	leaq	-144(%rbp), %r11
	movups	%xmm2, (%r11)
	pshufd	$0x4E, %xmm2, %xmm15
	movq	%xmm15, %rdi
	leaq	(%rdi,%r8,1), %rax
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

