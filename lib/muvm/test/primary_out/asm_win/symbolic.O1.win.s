	.text
	.globl	symcpy                          # -- Begin function symcpy
	.p2align	4
	.def	symcpy; .scl 2; .type 32; .endef
symcpy:                                 # @symcpy
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_6:
	cmpq	%rdi, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	retq
# %bb.2:
.LBB1_7:
	movq	%rsi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%r8, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	movq	%rcx, (%rax)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



