	.att_syntax
	.file "muvm"

	.text
	.globl	nest                            # -- Begin function nest
	.p2align	4
	.type	nest,@function
nest:                                   # @nest
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	.cfi_def_cfa_offset 24
	movq	%rdi, %rsi
# %bb.0:
.LBB1_3:
	xorl	%edi, %edi
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	$3, %rdi
	jl	.LBB1_5
# %bb.10:
.LBB1_13:
	imulq	$10, %rcx
	addq	%rdi, %rcx
	leaq	(%rcx,%r8,1), %rax
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_6:
# %bb.4:
.LBB1_7:
	cmpq	$7, %rsi
	je	.LBB1_8
# %bb.6:
.LBB1_9:
	leaq	2(%r8), %rax
	movq	%rax, %rbx
# %bb.7:
.LBB1_10:
# %bb.8:
.LBB1_11:
	leaq	1(%rcx), %rdx
	cmpq	$4, %rdx
	jge	.LBB1_12
	movq	%rdx, %rcx
	movq	%rbx, %r8
	jmp	.LBB1_6
# %bb.5:
.LBB1_8:
	leaq	1(%r8), %r9
	movq	%r9, %rbx
	jmp	.LBB1_10
# %bb.9:
.LBB1_12:
	leaq	1(%rdi), %r12
	movq	%r12, %rdi
	jmp	.LBB1_4
.Lfunc_end1:
	.size	nest, .Lfunc_end1-nest
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB48_49:
	movq	$7, %rdi
	call	nest
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end48:
	.size	main, .Lfunc_end48-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

