	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movq	%rcx, %rdi
	movq	%rdx, %r9
# %bb.0:
.LBB1_4:
	addq	$7, %rdi
	testq	%r9, %r9
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	leaq	1(%rdi), %r8
	movq	%r8, %rdi
# %bb.3:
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



