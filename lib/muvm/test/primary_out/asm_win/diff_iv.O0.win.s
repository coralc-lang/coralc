	.text
	.globl	diviv                           # -- Begin function diviv
	.p2align	4
	.def	diviv; .scl 2; .type 32; .endef
diviv:                                  # @diviv
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	$1, %r9
# %bb.1:
.LBB1_5:
	imulq	$8, %r8, %rdx
	movq	%rsi, %rcx
	movq	%rdx, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	cmpq	%rdi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	retq
# %bb.2:
.LBB1_6:
	imulq	$8, %r9, %rax
	movq	%rsi, %rdx
	movq	%rax, %r11
	addq	%r11, %rdx
	movq	%rcx, (%rdx)
	leaq	1(%r8), %rax
	leaq	1(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



