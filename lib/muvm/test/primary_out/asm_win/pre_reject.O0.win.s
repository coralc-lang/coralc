	.text
	.globl	unsafe_div                      # -- Begin function unsafe_div
	.p2align	4
	.def	unsafe_div; .scl 2; .type 32; .endef
unsafe_div:                             # @unsafe_div
	movq	%rdx, %r9
	movl	%r8d, %eax
	movq	%rcx, %r8
# %bb.0:
.LBB1_5:
	testl	%eax, %eax
	jne	.LBB1_6
# %bb.2:
.LBB1_7:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %rsi
	addq	$2, %rsi
	movq	%rsi, %rax
# %bb.3:
.LBB1_8:
	retq
# %bb.1:
.LBB1_6:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %rdi
	addq	$1, %rdi
	movq	%rdi, %rax
	jmp	.LBB1_8
.Lfunc_end1:
                                        # -- End function



