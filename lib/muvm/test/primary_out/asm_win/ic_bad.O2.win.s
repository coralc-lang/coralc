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
	leaq	-88(%rbp), %r9
	leaq	-80(%rbp), %rsi
	xorl	%ecx, %ecx
# %bb.2:
.LBB1_45:
	movq	(%rdi), %rdx
	addq	$1, %rdx
	movq	%rdx, (%rdi)
	addq	$1, %rcx
	cmpq	$4, %rcx
	jge	.Lphi1_70_f
	jmp	.LBB1_45
.Lphi1_70_f:
	xorl	%edi, %edi
# %bb.3:
.LBB1_50:
	movq	(%r9), %rax
	addq	$1, %rax
	movq	%rax, (%r9)
	leaq	1(%rdi), %rax
	cmpq	$4, %rax
	jge	.Lphi1_85_f
	movq	%rax, %rdi
	jmp	.LBB1_50
.Lphi1_85_f:
	xorl	%edi, %edi
# %bb.4:
.LBB1_55:
	movq	(%rsi), %r8
	addq	$1, %r8
	movq	%r8, (%rsi)
	leaq	1(%rdi), %r8
	cmpq	$4, %r8
	jge	.LBB1_9
	movq	%r8, %rdi
	jmp	.LBB1_55
# %bb.1:
.LBB1_9:
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



