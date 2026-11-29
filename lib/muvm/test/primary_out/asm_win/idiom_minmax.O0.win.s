	.text
	.globl	mn                              # -- Begin function mn
	.p2align	4
	.def	mn; .scl 2; .type 32; .endef
mn:                                     # @mn
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	cmpq	%rsi, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %rax
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	mx                              # -- Begin function mx
	.p2align	4
	.def	mx; .scl 2; .type 32; .endef
mx:                                     # @mx
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB8_11:
	cmpq	%rsi, %rdi
	setg	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %rax
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbx
	pushq	%r12
	subq	$8, %rsp
	movq	%rcx, %rbx
# %bb.0:
.LBB15_17:
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	$7, %rdx
	call	mn
	addq	$32, %rsp
	movq	%rax, %r12
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	$7, %rdx
	call	mx
	addq	$32, %rsp
	movq	%rax, %rdi
	leaq	(%r12,%rdi,1), %rsi
	movl	%esi, %eax
	addq	$8, %rsp
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end15:
                                        # -- End function



