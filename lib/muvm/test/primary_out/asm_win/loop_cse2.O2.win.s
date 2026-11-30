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
	retq
.Lfunc_end8:
                                        # -- End function



