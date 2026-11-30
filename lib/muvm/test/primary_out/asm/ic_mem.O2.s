	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$120, %rsp
# %bb.0:
.LBB1_2:
	leaq	-160(%rbp), %rdi
	leaq	-128(%rbp), %r8
	leaq	-96(%rbp), %rsi
	xorl	%r10d, %r10d
	movq	%r10, -48(%rbp)
	xorl	%eax, %eax
	movq	%rdi, %r15
# %bb.1:
.LBB1_92:
	movq	%rax, (%r15)
	movq	-48(%rbp), %r10
	addq	$1, %r10
	movq	%r10, -56(%rbp)
	leaq	1(%rax), %r12
	leaq	8(%r15), %r10
	movq	%r10, -64(%rbp)
	movq	-56(%rbp), %r10
	cmpq	$4, %r10
	jge	.Lphi1_118_f
	movq	-56(%rbp), %r10
	movq	%r10, -48(%rbp)
	movq	%r12, %rax
	movq	-64(%rbp), %r15
	jmp	.LBB1_92
.Lphi1_118_f:
	xorl	%r14d, %r14d
	movq	$4, %rax
	movq	%r8, %r12
# %bb.2:
.LBB1_97:
	movq	%rax, (%r12)
	addq	$1, %r14
	leaq	1(%rax), %rbx
	leaq	8(%r12), %r13
	cmpq	$4, %r14
	jge	.Lphi1_134_f
	movq	%rbx, %rax
	movq	%r13, %r12
	jmp	.LBB1_97
.Lphi1_134_f:
	xorl	%edx, %edx
	movq	$8, %r8
	movq	%rsi, %rax
# %bb.3:
.LBB1_102:
	movq	%r8, (%rax)
	addq	$1, %rdx
	leaq	1(%r8), %r9
	leaq	8(%rax), %rcx
	cmpq	$4, %rdx
	jge	.LBB1_103
	movq	%r9, %r8
	movq	%rcx, %rax
	jmp	.LBB1_102
# %bb.4:
.LBB1_103:
	movups	(%rdi), %xmm0
	movq	%xmm0, %rsi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rdx
	leaq	-144(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r8
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rbx
	leaq	-128(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r9
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r12
	leaq	-112(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rax
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r13
	leaq	-96(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rcx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r14
	leaq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rdi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r15
	addq	%rsi, %rdx
	addq	%r8, %rbx
	addq	%r9, %r12
	addq	%rax, %r13
	addq	%rcx, %r14
	addq	%rdi, %r15
	addq	%rbx, %rdx
	addq	%r13, %r12
	addq	%r15, %r14
	addq	%r12, %rdx
	leaq	(%r14,%rdx,1), %rdi
	movl	%edi, %eax
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

