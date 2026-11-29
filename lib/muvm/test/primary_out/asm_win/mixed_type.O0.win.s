	.text
	.globl	mix                             # -- Begin function mix
	.p2align	4
	.def	mix; .scl 2; .type 32; .endef
mix:                                    # @mix
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpq	$64, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	retq
# %bb.2:
.LBB1_6:
	movq	%rdi, %r9
	movq	%r8, %r11
	addq	%r11, %r9
	movq	%rsi, %rax
	movq	%r8, %r11
	addq	%r11, %rax
	movq	(%rax), %rax
	movq	%rax, (%r9)
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



