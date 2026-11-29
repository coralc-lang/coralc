	.text
	.globl	diviv                           # -- Begin function diviv
	.p2align	4
	.def	diviv; .scl 2; .type 32; .endef
diviv:                                  # @diviv
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	movq	(%rsi), %r8
	leaq	8(%rsi), %rsi
	xorl	%r9d, %r9d
	movq	%rsi, %rcx
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %r9
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	retq
# %bb.2:
.LBB1_6:
	movq	%r8, (%rcx)
	leaq	1(%r9), %rax
	leaq	64(%rcx), %rdx
	movq	%rax, %r9
	movq	%rdx, %rcx
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



