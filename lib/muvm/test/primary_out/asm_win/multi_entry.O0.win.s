	.text
	.globl	multi                           # -- Begin function multi
	.p2align	4
	.def	multi; .scl 2; .type 32; .endef
multi:                                  # @multi
	movq	%rdx, %rdi
	movq	%r8, %rsi
	movq	%rcx, %r8
# %bb.0:
.LBB1_5:
	testq	%r8, %r8
	jg	.LBB1_6
# %bb.2:
.LBB1_7:
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_8:
	cmpq	$64, %r8
	jb	.LBB1_9
# %bb.5:
.LBB1_10:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_6:
	xorl	%r8d, %r8d
	jmp	.LBB1_8
# %bb.4:
.LBB1_9:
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
	jmp	.LBB1_8
.Lfunc_end1:
                                        # -- End function



