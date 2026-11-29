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
	subq	$104, %rsp
# %bb.0:
.LBB1_2:
	leaq	-136(%rbp), %rdi
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$3, %rsi
	jl	.LBB1_4
# %bb.7:
.LBB1_9:
	movq	(%rdi), %rsi
	leaq	-128(%rbp), %r8
	movq	(%r8), %r8
	leaq	-120(%rbp), %r9
	movq	(%r9), %r9
	leaq	-112(%rbp), %rax
	movq	(%rax), %rax
	leaq	-104(%rbp), %rcx
	movq	(%rcx), %rcx
	leaq	-96(%rbp), %rdx
	movq	(%rdx), %rdx
	leaq	-88(%rbp), %rbx
	movq	(%rbx), %rbx
	leaq	-80(%rbp), %r12
	movq	(%r12), %r12
	leaq	-72(%rbp), %r13
	movq	(%r13), %r13
	leaq	-64(%rbp), %r14
	movq	(%r14), %r14
	leaq	-56(%rbp), %r15
	movq	(%r15), %r15
	leaq	-48(%rbp), %rdi
	movq	(%rdi), %rdi
	addq	%r8, %rsi
	addq	%rax, %r9
	addq	%rdx, %rcx
	addq	%r12, %rbx
	addq	%r14, %r13
	addq	%rdi, %r15
	addq	%r9, %rsi
	addq	%rbx, %rcx
	addq	%r15, %r13
	addq	%rcx, %rsi
	leaq	(%rsi,%r13,1), %rdi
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
# %bb.2:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_5:
# %bb.4:
.LBB1_6:
	imulq	$4, %rsi, %r9
	addq	%r8, %r9
	movq	%rdi, %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%r9, (%rax)
# %bb.5:
.LBB1_7:
	addq	$1, %r8
	cmpq	$4, %r8
	jl	.LBB1_5
# %bb.6:
.LBB1_8:
	leaq	1(%rsi), %r9
	movq	%r9, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

