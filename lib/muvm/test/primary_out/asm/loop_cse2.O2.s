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
	subq	$16, %rsp
# %bb.0:
.LBB1_2:
	leaq	-16(%rbp), %rdi
	xorl	%eax, %eax
	xorl	%esi, %esi
	movq	%rdi, %r8
# %bb.1:
.LBB1_45:
	movq	(%r8), %r9
	addq	%r9, %rsi
	addq	$1, %rax
	leaq	1(%r8), %r9
	cmpq	$10, %rax
	jge	.LBB1_46
	movq	%r9, %r8
	jmp	.LBB1_45
# %bb.2:
.LBB1_46:
	movl	%esi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sum_of_n                        # -- Begin function sum_of_n
	.p2align	4
	.type	sum_of_n,@function
sum_of_n:                               # @sum_of_n
	.cfi_startproc
# %bb.0:
.LBB8_11:
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	movq	%rdi, %r9
# %bb.1:
.LBB8_12:
	movq	(%r9), %rax
	addq	%rax, %r8
	addq	$1, %rcx
	leaq	1(%r9), %rax
	cmpq	%rsi, %rcx
	jge	.LBB8_13
	movq	%rax, %r9
	jmp	.LBB8_12
# %bb.2:
.LBB8_13:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	sum_of_n, .Lfunc_end8-sum_of_n
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

