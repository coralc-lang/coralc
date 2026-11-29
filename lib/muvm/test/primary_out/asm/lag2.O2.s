	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	.cfi_def_cfa_offset 24
	movq	%rsi, %rax
# %bb.0:
.LBB1_4:
	movups	(%rax), %xmm0
	movq	%xmm0, %rsi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r8
	leaq	16(%rax), %rax
	xorl	%ecx, %ecx
	movq	%r8, %rdx
	movq	%rsi, %r9
	movq	%rax, %rdx
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %rcx
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	%r9, (%rdx)
	leaq	1(%rcx), %r12
	leaq	8(%rdx), %rbx
	movq	%r12, %rcx
	movq	%r9, %r10
	movq	%rdx, %r11
	movq	%r10, %rdx
	movq	%r11, %r9
	movq	%rbx, %rdx
	jmp	.LBB1_5
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

