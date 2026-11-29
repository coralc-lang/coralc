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
	xorl	%esi, %esi
	movq	$0, %r10
	movq	%r10, %xmm15
	movaps	%xmm15, %xmm0
# %bb.1:
.LBB1_3:
	cmpq	$8, %rsi
	jl	.LBB1_4
# %bb.4:
.LBB1_6:
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	movq	%rdi, %r8
	movq	%rsi, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	(%r8), %rdx
	movaps	%xmm0, %xmm1
	addsd	%xmm2, %xmm1
# %bb.3:
.LBB1_5:
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movaps	%xmm1, %xmm0
	jmp	.LBB1_3
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

