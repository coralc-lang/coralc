	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
	movq	$1, %rax
# %bb.1:
.LBB1_6:
	movq	%rsi, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	cmpq	%rdi, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	retq
# %bb.2:
.LBB1_7:
	movq	%r8, %rdx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	$0, (%rdx)
	movq	%rsi, %rdx
	movq	%rax, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	leaq	1(%r9), %rcx
	leaq	1(%rax), %rdx
	movq	%rcx, %r9
	movq	%rdx, %rax
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



