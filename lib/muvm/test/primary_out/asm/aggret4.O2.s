	.att_syntax
	.file "muvm"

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
.LBB1_6:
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
.Lfunc_end1:
	.size	mk24, .Lfunc_end1-mk24
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fwd                             # -- Begin function fwd
	.p2align	4
	.type	fwd,@function
fwd:                                    # @fwd
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	movq	%rdi, -16(%rbp)
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	movq	%r8, %r9
	movq	%rcx, %r8
# %bb.0:
.LBB20_25:
	movq	%rsi, %rdx
	movq	%r8, %rcx
	movq	%r9, %r8
	movq	%rdi, %rsi
	movq	-16(%rbp), %rdi
	movq	%rbp, %rsp
	popq	%rbp
	jmp	mk24
	movq	%rax, %rsi
	movq	-16(%rbp), %rdi
	movq	$24, %rcx
	rep	movsb
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end20:
	.size	fwd, .Lfunc_end20-fwd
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
	subq	$32, %rsp
# %bb.0:
.LBB28_29:
	movq	$10, %rsi
	movq	$20, %rdx
	movq	$30, %rcx
	movq	$40, %r8
	leaq	-32(%rbp), %rdi
	call	mk24
	leaq	-32(%rbp), %rdi
	movq	(%rdi), %r9
	movq	8(%rdi), %rsi
	movq	16(%rdi), %r8
	addq	%rsi, %r9
	addq	%r9, %r8
	cmpq	$60, %r8
	sete	%r8b
	movzbl	%r8b, %r8d
	imull	$42, %r8d, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end28:
	.size	main, .Lfunc_end28-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

