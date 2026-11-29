	.att_syntax
	.file "muvm"

	.text
	.globl	mk4                             # -- Begin function mk4
	.p2align	4
	.type	mk4,@function
mk4:                                    # @mk4
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rsi
	movl	%edi, (%rsi)
	movq	%rsi, %rax
	movq	(%rax), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	mk4, .Lfunc_end1-mk4
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mk12                            # -- Begin function mk12
	.p2align	4
	.type	mk12,@function
mk12:                                   # @mk12
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movq	%rdi, %r8
	movl	%esi, %edi
# %bb.0:
.LBB8_11:
	leaq	-16(%rbp), %rsi
	movq	%r8, (%rsi)
	leaq	-8(%rbp), %r8
	movl	%edi, (%r8)
	movq	%rsi, %rax
	movq	(%rax), %rcx
	movq	8(%rax), %rdx
	movq	%rcx, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	mk12, .Lfunc_end8-mk12
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mk16                            # -- Begin function mk16
	.p2align	4
	.type	mk16,@function
mk16:                                   # @mk16
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movq	%rdi, %r8
	movq	%rsi, %rdi
# %bb.0:
.LBB21_24:
	leaq	-16(%rbp), %rsi
	movq	%r8, (%rsi)
	leaq	-8(%rbp), %r8
	movq	%rdi, (%r8)
	movq	%rsi, %rax
	movq	(%rax), %rcx
	movq	8(%rax), %rdx
	movq	%rcx, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	mk16, .Lfunc_end21-mk16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mk24                            # -- Begin function mk24
	.p2align	4
	.type	mk24,@function
mk24:                                   # @mk24
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, %r9
	movq	%rdx, %r8
	movq	%rcx, %rdi
# %bb.0:
.LBB32_36:
	leaq	-48(%rbp), %rsi
	movq	%r9, (%rsi)
	leaq	-40(%rbp), %r9
	movq	%r8, (%r9)
	leaq	-32(%rbp), %r8
	movq	%rdi, (%r8)
	movq	-16(%rbp), %rdi
	movq	$24, %rcx
	rep	movsb
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end32:
	.size	mk24, .Lfunc_end32-mk24
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mku                             # -- Begin function mku
	.p2align	4
	.type	mku,@function
mku:                                    # @mku
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB47_49:
	leaq	-16(%rbp), %rsi
	movq	%rdi, (%rsi)
	movq	%rsi, %rax
	movq	(%rax), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end47:
	.size	mku, .Lfunc_end47-mku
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
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$120, %rsp
# %bb.0:
.LBB55_56:
	movq	$7, %rdi
	call	mk4
	movq	%rax, -80(%rbp)
	leaq	-80(%rbp), %rdi
	movl	(%rdi), %ebx
	movq	$100, %rdi
	movq	$23, %rsi
	call	mk12
	movq	%rax, -96(%rbp)
	movq	%rdx, -88(%rbp)
	leaq	-96(%rbp), %rdi
	movq	(%rdi), %r12
	movl	8(%rdi), %r13d
	movq	$1000, %rdi
	movq	$2000, %rsi
	call	mk16
	movq	%rax, -112(%rbp)
	movq	%rdx, -104(%rbp)
	leaq	-112(%rbp), %rdi
	movq	(%rdi), %r14
	movq	8(%rdi), %r15
	movq	$1, %rsi
	movq	$2, %rdx
	movq	$3, %rcx
	leaq	-144(%rbp), %rdi
	call	mk24
	leaq	-144(%rbp), %rdi
	movq	(%rdi), %r10
	movq	%r10, -48(%rbp)
	movq	8(%rdi), %r10
	movq	%r10, -56(%rbp)
	movq	16(%rdi), %r10
	movq	%r10, -64(%rbp)
	movq	$99, %rdi
	call	mku
	movq	%rax, -160(%rbp)
	leaq	-160(%rbp), %rdi
	movq	(%rdi), %rsi
	leaq	(%r12,%r13,1), %r8
	leaq	(%r14,%r8,1), %rdi
	leaq	(%r15,%rdi,1), %r8
	movq	-48(%rbp), %rdi
	addq	%r8, %rdi
	movq	-56(%rbp), %r8
	addq	%rdi, %r8
	movq	-64(%rbp), %rdi
	addq	%r8, %rdi
	addq	%rdi, %rsi
	leaq	(%rbx,%rsi,1), %rdi
	cmpq	$3235, %rdi
	sete	%dil
	movzbl	%dil, %edi
	imull	$42, %edi, %eax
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
.Lfunc_end55:
	.size	main, .Lfunc_end55-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

