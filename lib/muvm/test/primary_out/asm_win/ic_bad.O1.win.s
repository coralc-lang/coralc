	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$96, %rsp
# %bb.0:
.LBB1_2:
	leaq	-96(%rbp), %rdi
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$3, %rsi
	jge	.LBB1_9
	xorl	%r8d, %r8d
	jmp	.LBB1_5
# %bb.4:
.LBB1_9:
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB1_5:
	movq	%rdi, %r9
	movq	%rsi, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %rax
	addq	$1, %rax
	movq	%rax, (%r9)
	addq	$1, %r8
	cmpq	$4, %r8
	jl	.LBB1_5
# %bb.3:
.LBB1_8:
	leaq	1(%rsi), %r9
	movq	%r9, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



