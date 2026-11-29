	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_2:
	leaq	-16(%rbp), %rdi
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	$10, %rdx
	call	sum_of_n
	addq	$32, %rsp
	movq	%rax, %rsi
	movl	%esi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	sum_of_n                        # -- Begin function sum_of_n
	.p2align	4
	.def	sum_of_n; .scl 2; .type 32; .endef
sum_of_n:                               # @sum_of_n
	movq	%rcx, %rdi
	movq	%rdx, %rsi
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
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	sum_no_invariant                # -- Begin function sum_no_invariant
	.p2align	4
	.def	sum_no_invariant; .scl 2; .type 32; .endef
sum_no_invariant:                       # @sum_no_invariant
	movq	%rcx, %rdi
	movq	%rdx, %rsi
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
	retq
.Lfunc_end26:
                                        # -- End function



