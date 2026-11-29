	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rsi
	movq	%r9, %r10
	movq	%rsi, %r9
	movq	%rsi, %r11
	# phi cycle overflow
# %bb.1:
.LBB1_6:
	cmpq	$10, %rdi
	jl	.LBB1_6
# %bb.2:
.LBB1_7:
	movq	(%rax), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



