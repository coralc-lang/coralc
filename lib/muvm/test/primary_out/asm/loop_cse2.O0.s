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
	movq	$10, %rsi
	call	sum_of_n
	movq	%rax, %rsi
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
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB8_12:
	movq	%rdi, %rax
	movq	%r8, %r11
	addq	%r11, %rax
	movq	(%rax), %rax
	addq	%rax, %r9
	addq	$1, %r8
	cmpq	%rsi, %r8
	jl	.LBB8_12
# %bb.2:
.LBB8_13:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	sum_of_n, .Lfunc_end8-sum_of_n
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sum_no_invariant                # -- Begin function sum_no_invariant
	.p2align	4
	.type	sum_no_invariant,@function
sum_no_invariant:                       # @sum_no_invariant
	.cfi_startproc
# %bb.0:
.LBB26_29:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB26_30:
	leaq	0(%r8), %rax
	movq	%rdi, %rcx
	movq	%rax, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	addq	%rcx, %r9
	addq	$1, %r8
	cmpq	%rsi, %r8
	jl	.LBB26_30
# %bb.2:
.LBB26_31:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end26:
	.size	sum_no_invariant, .Lfunc_end26-sum_no_invariant
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

