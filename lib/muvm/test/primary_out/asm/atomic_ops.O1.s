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
	subq	$24, %rsp
# %bb.0:
.LBB1_2:
	leaq	-24(%rbp), %rbx
	movq	$5, -24(%rbp)
	movq	%rbx, %rcx
	movq	$6, %rdx
	movq	(%rcx), %rax
.Lmain_rmw7:
	movq	%rax, %r8
	addq	%rdx, %r8
	lock	cmpxchgq %r8, (%rcx)
	jne	.Lmain_rmw7
	movq	%rax, %rdi
	movq	-24(%rbp), %rsi
	addl	%edi, %esi
	leal	-6(%rsi), %eax
	leaq	-8(%rbp), %rsp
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

