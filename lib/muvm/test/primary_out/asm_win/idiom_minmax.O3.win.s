	.text
	.globl	mn                              # -- Begin function mn
	.p2align	4
	.def	mn; .scl 2; .type 32; .endef
mn:                                     # @mn
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	movq	%rdi, %rax
	movq	%rsi, %r11
	cmpq	%r11, %rax
	cmovg	%r11, %rax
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
	movq	%rdi, %rax
	movq	%rsi, %r11
	cmpq	%r11, %rax
	cmovl	%r11, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB15_17:
	movq	%rdi, %r8
	movq	$7, %r11
	cmpq	%r11, %r8
	cmovg	%r11, %r8
	movq	%rdi, %rsi
	movq	$7, %r11
	cmpq	%r11, %rsi
	cmovl	%r11, %rsi
	leaq	(%r8,%rsi,1), %rdi
	movl	%edi, %eax
	retq
.Lfunc_end15:
                                        # -- End function



