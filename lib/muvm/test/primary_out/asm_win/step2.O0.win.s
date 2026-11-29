	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	$2, %r9
# %bb.1:
.LBB1_5:
	movq	%rsi, %rcx
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	cmpq	%rdi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	retq
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%rcx, (%rax)
	leaq	2(%r8), %rax
	leaq	2(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



