	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	addq	$7, %rsi
	testq	%rdi, %rdi
	setne	%dil
	movzbl	%dil, %edi
	leaq	(%rsi,%rsi,2), %r8
	addq	$1, %rsi
	movq	%rsi, %rax
	movq	%r8, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	retq
.Lfunc_end1:
                                        # -- End function



