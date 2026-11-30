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
	pushq	%r15
	subq	$104, %rsp
# %bb.0:
.LBB1_2:
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$3, %rsi
	jl	.LBB1_4
# %bb.7:
.LBB1_9:
	movq	-136(%rbp), %rsi
	movq	-128(%rbp), %r8
	movq	-120(%rbp), %r9
	movq	-112(%rbp), %rax
	movq	-104(%rbp), %rcx
	movq	-96(%rbp), %rdx
	movq	-88(%rbp), %rbx
	movq	-80(%rbp), %r12
	movq	-72(%rbp), %r13
	movq	-64(%rbp), %r14
	movq	-56(%rbp), %r15
	movq	-48(%rbp), %rdi
	addq	%r8, %rsi
	addq	%rax, %r9
	addq	%rdx, %rcx
	addq	%r12, %rbx
	addq	%r14, %r13
	addq	%rdi, %r15
	addq	%r9, %rsi
	addq	%rbx, %rcx
	addq	%r15, %r13
	addq	%rcx, %rsi
	leaq	(%rsi,%r13,1), %rdi
	movl	%edi, %eax
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_5:
# %bb.4:
.LBB1_6:
	imulq	$4, %rsi, %r9
	addq	%r8, %r9
	leaq	-136(%rbp), %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%r9, (%rax)
# %bb.5:
.LBB1_7:
	addq	$1, %r8
	cmpq	$4, %r8
	jl	.LBB1_5
# %bb.6:
.LBB1_8:
	leaq	1(%rsi), %r9
	movq	%r9, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



