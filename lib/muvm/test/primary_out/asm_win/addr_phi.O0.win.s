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
	movq	%rdi, %rsi
# %bb.1:
.LBB1_3:
	movq	(%rsi), %r8
	cmpq	$7, %r8
	jl	.LBB1_4
# %bb.3:
.LBB1_5:
	movl	%r8d, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	movq	$7, (%rsi)
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



