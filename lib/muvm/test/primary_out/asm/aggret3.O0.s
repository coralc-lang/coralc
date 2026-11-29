	.att_syntax
	.file "muvm"

	.text
	.globl	sum7                            # -- Begin function sum7
	.p2align	4
	.type	sum7,@function
sum7:                                   # @sum7
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movq	%rdx, %rax
	movq	%rdi, %rdx
	movq	16(%rbp), %rdi
	movq	%rsi, %r10
	movq	%r9, %rsi
	movq	%rcx, %r9
	movq	%r10, %rcx
# %bb.0:
.LBB1_9:
	addq	%rcx, %rdx
	addq	%rax, %rdx
	addq	%r9, %rdx
	addq	%r8, %rdx
	addq	%rsi, %rdx
	leaq	(%rdx,%rdi,1), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sum7, .Lfunc_end1-sum7
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mk32                            # -- Begin function mk32
	.p2align	4
	.type	mk32,@function
mk32:                                   # @mk32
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
	subq	$56, %rsp
	movq	%rdi, -40(%rbp)
	movq	%rdx, %rbx
	movq	%rcx, %r12
	movq	%r8, %r13
	movq	%r9, %r8
	movq	16(%rbp), %r9
	movq	24(%rbp), %rax
# %bb.0:
.LBB17_25:
	subq	$16, %rsp
	movq	%rax, %r10
	movq	%r10, 0(%rsp)
	movq	%rsi, %rdi
	movq	%rbx, %rsi
	movq	%r12, %rdx
	movq	%r13, %rcx
	call	sum7
	addq	$16, %rsp
	movq	%rax, %rdi
	leaq	-72(%rbp), %rsi
	movq	%rdi, (%rsi)
	leaq	-64(%rbp), %rdi
	movq	%rbx, (%rdi)
	leaq	-56(%rbp), %rdi
	movq	%r12, (%rdi)
	leaq	-48(%rbp), %rdi
	movq	%r13, (%rdi)
	movq	-40(%rbp), %rdi
	movq	$32, %rcx
	rep	movsb
	leaq	-24(%rbp), %rsp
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
.Lfunc_end17:
	.size	mk32, .Lfunc_end17-mk32
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mk32fwd                         # -- Begin function mk32fwd
	.p2align	4
	.type	mk32fwd,@function
mk32fwd:                                # @mk32fwd
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	subq	$56, %rsp
	movq	%rdi, -24(%rbp)
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	movq	%r9, %rax
	movq	24(%rbp), %rdx
	movq	%r8, %r9
	movq	%rcx, %r8
	movq	16(%rbp), %rcx
# %bb.0:
.LBB42_50:
	subq	$16, %rsp
	movq	%rcx, %r10
	movq	%r10, 0(%rsp)
	movq	%rdx, %r10
	movq	%r10, 8(%rsp)
	movq	%rsi, %rdx
	movq	%r8, %rcx
	movq	%r9, %r8
	movq	%rax, %r9
	movq	%rdi, %rsi
	leaq	-56(%rbp), %rdi
	call	mk32
	addq	$16, %rsp
	leaq	-56(%rbp), %rbx
	movq	%rbx, %rsi
	movq	-24(%rbp), %rdi
	movq	$32, %rcx
	rep	movsb
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end42:
	.size	mk32fwd, .Lfunc_end42-mk32fwd
	.cfi_endproc
                                        # -- End function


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
	subq	$64, %rsp
# %bb.0:
.LBB53_54:
	subq	$16, %rsp
	movq	$6, 0(%rsp)
	movq	$7, 8(%rsp)
	movq	$1, %rsi
	movq	$2, %rdx
	movq	$3, %rcx
	movq	$4, %r8
	movq	$5, %r9
	leaq	-48(%rbp), %rdi
	call	mk32
	addq	$16, %rsp
	leaq	-48(%rbp), %rdi
	movq	(%rdi), %rbx
	movq	8(%rdi), %r9
	movq	16(%rdi), %rsi
	movq	24(%rdi), %r8
	leaq	(%rbx,%r9,1), %rdi
	addq	%rsi, %rdi
	leaq	(%rdi,%r8,1), %r12
	subq	$16, %rsp
	movq	$6, 0(%rsp)
	movq	$7, 8(%rsp)
	movq	$1, %rsi
	movq	$2, %rdx
	movq	$3, %rcx
	movq	$4, %r8
	movq	$5, %r9
	leaq	-80(%rbp), %rdi
	call	mk32fwd
	addq	$16, %rsp
	leaq	-80(%rbp), %rdi
	movq	(%rdi), %rsi
	cmpq	%rbx, %rsi
	sete	%sil
	movzbl	%sil, %esi
	cmpq	$37, %r12
	sete	%dil
	movzbl	%dil, %edi
	addl	%edi, %esi
	imull	$21, %esi, %eax
	leaq	-16(%rbp), %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end53:
	.size	main, .Lfunc_end53-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

