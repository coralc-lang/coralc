	.att_syntax
	.file "muvm"

	.text
	.globl	tri                             # -- Begin function tri
	.p2align	4
	.type	tri,@function
tri:                                    # @tri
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
	subq	$24, %rsp
	movq	%rsi, %rax
	movq	%rdx, %rbx
	movq	%r8, %r12
	movq	16(%rbp), %r13
	movq	%rdi, %rdx
	movq	%rcx, %r8
	movq	%r9, %rdi
# %bb.0:
.LBB1_9:
	xorl	%r14d, %r14d
	movq	%rdx, %r10
	movq	%r10, -48(%rbp)
	movq	%rax, %rcx
	movq	%rbx, %r15
	movq	%r8, %r9
	movq	%r12, %r10
	movq	%r10, -56(%rbp)
	movq	%rdi, %rsi
# %bb.1:
.LBB1_10:
	cmpq	%r13, %r14
	jge	.LBB1_12
# %bb.2:
.LBB1_11:
	leaq	1(%r14), %r15
	movq	%r15, %r14
	movq	%rcx, %r10
	movq	%r10, -48(%rbp)
	movq	-48(%rbp), %rcx
	movq	%r9, %r11
	subq	$16, %rsp
	movq	%r15, 0(%rsp)
	movq	%r11, %r15
	movq	0(%rsp), %r9
	subq	$16, %rsp
	movq	%rsi, 0(%rsp)
	subq	$16, %rsp
	movq	%r10, 0(%rsp)
	movq	16(%rsp), %r10
	movq	%r10, -56(%rbp)
	movq	0(%rsp), %r10
	movq	-56(%rbp), %rsi
	addq	$48, %rsp
	jmp	.LBB1_10
# %bb.3:
.LBB1_12:
	movq	-48(%rbp), %rdi
	addq	%r15, %rdi
	movq	-56(%rbp), %r8
	addq	%rdi, %r8
	addq	%r8, %rcx
	addq	%rcx, %r9
	leaq	(%rsi,%r9,1), %rax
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
	.size	tri, .Lfunc_end1-tri
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB33_34:
	xorl	%r9d, %r9d
	movq	$1, %rdx
	movq	$2, %r8
	movq	$3, %rax
	movq	$4, %rsi
	movq	$5, %rcx
	movq	$6, %rdi
# %bb.1:
.LBB33_57:
	cmpq	$10, %r9
	jge	.LBB33_59
# %bb.2:
.LBB33_58:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	movq	%r8, %r10
	movq	%rdx, %r11
	movq	%r10, %rdx
	movq	%r11, %r8
	subq	$16, %rsp
	movq	%rsi, 0(%rsp)
	subq	$16, %rsp
	movq	%rax, 0(%rsp)
	movq	16(%rsp), %rax
	movq	0(%rsp), %rsi
	subq	$16, %rsp
	movq	%rdi, 0(%rsp)
	subq	$16, %rsp
	movq	%rcx, 0(%rsp)
	movq	16(%rsp), %rcx
	movq	0(%rsp), %rdi
	addq	$64, %rsp
	jmp	.LBB33_57
# %bb.3:
.LBB33_59:
	addq	%rax, %rdx
	addq	%rdx, %rcx
	addq	%rcx, %r8
	addq	%r8, %rsi
	addq	%rsi, %rdi
	movl	%edi, %eax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end33:
	.size	main, .Lfunc_end33-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

