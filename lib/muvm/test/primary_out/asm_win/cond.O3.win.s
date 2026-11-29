	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rsi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	testq	%r8, %r8
	je	.Lphi1_12_f
	jmp	.LBB1_5
.Lphi1_12_f:
	xorl	%esi, %esi
# %bb.2:
.LBB1_7:
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB1_5:
	leaq	7(%rsi), %rdi
	imulq	$3, %rdi
	movq	%rdi, %rsi
	jmp	.LBB1_7
.Lfunc_end1:
                                        # -- End function



