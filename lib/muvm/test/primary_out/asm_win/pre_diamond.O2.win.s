	.text
	.globl	diamond                         # -- Begin function diamond
	.p2align	4
	.def	diamond; .scl 2; .type 32; .endef
diamond:                                # @diamond
	movq	%rdx, %rsi
	movq	%r8, %rdi
	movq	%rcx, %r8
# %bb.0:
.LBB1_5:
	addq	%rsi, %r8
	movq	%r8, %rax
	imulq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	shared_prefix                   # -- Begin function shared_prefix
	.p2align	4
	.def	shared_prefix; .scl 2; .type 32; .endef
shared_prefix:                          # @shared_prefix
	movq	%rcx, %rsi
	movl	%r8d, %edi
	movq	%rdx, %r8
# %bb.0:
.LBB20_24:
	subq	%r8, %rsi
	leaq	8(%rsi), %r8
	addq	$16, %rsi
	movq	%rsi, %rax
	movq	%r8, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	retq
.Lfunc_end20:
                                        # -- End function



