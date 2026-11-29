	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	addq	$7, %rdi
	testq	%r8, %r8
	je	.Lphi1_12_f
	jmp	.LBB1_5
.Lphi1_12_f:
	xorl	%edi, %edi
# %bb.2:
.LBB1_7:
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB1_5:
	leaq	(%rdi,%rdi,2), %rsi
	movq	%rsi, %rdi
	jmp	.LBB1_7
.Lfunc_end1:
                                        # -- End function



