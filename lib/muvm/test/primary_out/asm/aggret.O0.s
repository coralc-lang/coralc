	.att_syntax
	.file "muvm"

	.text
	.globl	mkpair                          # -- Begin function mkpair
	.p2align	4
	.type	mkpair,@function
mkpair:                                 # @mkpair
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
.LBB1_4:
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
.Lfunc_end1:
	.size	mkpair, .Lfunc_end1-mkpair
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mkbig                           # -- Begin function mkbig
	.p2align	4
	.type	mkbig,@function
mkbig:                                  # @mkbig
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, %rdi
# %bb.0:
.LBB14_16:
	leaq	-48(%rbp), %rsi
	movq	%rdi, (%rsi)
	movq	-16(%rbp), %rdi
	movq	$32, %rcx
	rep	movsb
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	mkbig, .Lfunc_end14-mkbig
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
	subq	$56, %rsp
# %bb.0:
.LBB22_23:
	movq	$40, %rdi
	movq	$2, %rsi
	call	mkpair
	movq	%rax, -24(%rbp)
	movq	%rdx, -16(%rbp)
	leaq	-24(%rbp), %rdi
	movq	(%rdi), %rdi
	leaq	2(%rdi), %rbx
	movq	$5, %rsi
	leaq	-56(%rbp), %rdi
	call	mkbig
	leaq	-56(%rbp), %rdi
	movq	(%rdi), %rdi
	leaq	(%rbx,%rdi,1), %rsi
	cmpq	$47, %rsi
	sete	%sil
	movzbl	%sil, %esi
	movl	%esi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	main, .Lfunc_end22-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

