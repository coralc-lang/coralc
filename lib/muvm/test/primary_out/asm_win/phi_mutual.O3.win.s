	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rcx, %rsi
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rdi
	cmpq	$10, %rsi
	jge	.Lphi1_37_f
	jmp	.LBB1_6
.Lphi1_37_f:
	movq	%r8, %r10
	movq	%rdi, %r8
	movq	%rdi, %r11
	# phi cycle overflow
# %bb.2:
.LBB1_33:
	movq	(%rsi), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.1:
.LBB1_6:
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



