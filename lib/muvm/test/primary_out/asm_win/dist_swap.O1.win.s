	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	subq	$128, %rsp
# %bb.0:
.LBB1_2:
	leaq	-128(%rbp), %rsi
	leaq	-160(%rbp), %rdi
	movq	$10, -64(%rbp)
	movq	$20, -56(%rbp)
	movq	$1, -96(%rbp)
	movq	$2, -88(%rbp)
	xorl	%eax, %eax
# %bb.1:
.LBB1_3:
	leaq	-64(%rbp), %rbx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rbx
	leaq	-96(%rbp), %r12
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %r12
	movq	(%rbx), %r13
	movq	(%r12), %r14
	movq	%r13, (%r12)
	movq	%r14, (%rbx)
	cmpq	$2, %rax
	jge	.Lphi1_35_f
	jmp	.LBB1_4
.Lphi1_35_f:
	xorl	%eax, %eax
# %bb.3:
.LBB1_6:
	leaq	-64(%rbp), %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	(%rdx), %rdx
	addq	$10, %rdx
	movq	%rsi, %rbx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rbx
	movq	%rdx, (%rbx)
	leaq	-96(%rbp), %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	(%rdx), %rdx
	addq	$20, %rdx
	movq	%rdi, %rbx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rbx
	movq	%rdx, (%rbx)
	cmpq	$2, %rax
	jl	.LBB1_7
# %bb.5:
.LBB1_8:
	movq	-56(%rbp), %r8
	movq	-120(%rbp), %rsi
	movq	-152(%rbp), %rdi
	addq	%rsi, %r8
	leaq	(%r8,%rdi,1), %rsi
	movl	%esi, %eax
	leaq	-32(%rbp), %rsp
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	leaq	1(%rax), %rdx
	movq	%rdx, %rax
	jmp	.LBB1_3
# %bb.4:
.LBB1_7:
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



