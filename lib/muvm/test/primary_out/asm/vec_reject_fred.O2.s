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
	subq	$64, %rsp
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %rdi
	movups	(%rdi), %xmm0
	movaps	%xmm0, %xmm8
	pshufd	$0x4E, %xmm0, %xmm6
	leaq	-48(%rbp), %rsi
	movups	(%rsi), %xmm0
	movaps	%xmm0, %xmm7
	pshufd	$0x4E, %xmm0, %xmm4
	leaq	-32(%rbp), %rsi
	movups	(%rsi), %xmm0
	movaps	%xmm0, %xmm5
	pshufd	$0x4E, %xmm0, %xmm2
	leaq	-16(%rbp), %rdi
	movups	(%rdi), %xmm0
	movaps	%xmm0, %xmm3
	pshufd	$0x4E, %xmm0, %xmm1
	movq	$0, %r10
	movq	%r10, %xmm0
	addsd	%xmm8, %xmm0
	addsd	%xmm6, %xmm0
	addsd	%xmm7, %xmm0
	addsd	%xmm4, %xmm0
	addsd	%xmm5, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm3, %xmm0
	addsd	%xmm1, %xmm0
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

