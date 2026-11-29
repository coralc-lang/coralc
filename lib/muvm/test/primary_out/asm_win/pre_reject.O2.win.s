	.text
	.globl	unsafe_div                      # -- Begin function unsafe_div
	.p2align	4
	.def	unsafe_div; .scl 2; .type 32; .endef
unsafe_div:                             # @unsafe_div
	movq	%rcx, %rsi
	movq	%rdx, %r9
	movl	%r8d, %edi
# %bb.0:
.LBB1_5:
	movq	%rsi, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %r8
	leaq	1(%r8), %rsi
	addq	$2, %r8
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	retq
.Lfunc_end1:
                                        # -- End function



