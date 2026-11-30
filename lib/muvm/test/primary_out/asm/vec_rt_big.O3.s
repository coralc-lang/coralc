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
	subq	$2248, %rsp
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	leaq	-1032(%rbp), %rsi
	leaq	-2056(%rbp), %rdi
	movq	%r8, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movups	%xmm0, (%rsi)
	leaq	-1016(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-1000(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-984(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-968(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-952(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-936(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-920(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-904(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-888(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-872(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-856(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-840(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-824(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-808(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-792(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-776(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-760(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-744(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-728(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-712(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-696(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-680(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-664(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-648(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-632(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-616(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-600(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-584(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-568(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-552(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-536(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-520(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-504(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-488(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-472(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-456(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-440(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-424(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-408(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-392(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-376(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-360(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-344(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-328(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-312(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-296(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-280(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-264(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-248(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-232(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-216(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-200(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-184(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-168(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-152(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-136(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-120(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-104(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-88(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-72(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-56(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-40(%rbp), %r11
	movups	%xmm0, (%r11)
	leaq	-24(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	$3, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%rdi, %rdx
# %bb.1:
.LBB1_4:
	cmpq	$128, %r8
	jl	.LBB1_5
# %bb.3:
.LBB1_7:
	movq	-2056(%rbp), %rsi
	movq	-1040(%rbp), %rdi
	leaq	(%rsi,%rdi,1), %rax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movups	(%rax), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -2248(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -2232(%rbp)
	movq	-2248(%rbp), %r10
	movq	-2232(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -2216(%rbp)
	movq	-2240(%rbp), %r10
	movq	-2224(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -2208(%rbp)
	movups	-2216(%rbp), %xmm2
	movups	%xmm2, (%rdx)
	leaq	2(%r8), %r9
	leaq	16(%rax), %rcx
	leaq	16(%rdx), %rbx
	movq	%r9, %r8
	movq	%rcx, %rax
	movq	%rbx, %rdx
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

