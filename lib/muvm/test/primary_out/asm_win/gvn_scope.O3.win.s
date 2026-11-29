	.text
	.globl	same_text                       # -- Begin function same_text
	.p2align	4
	.def	same_text; .scl 2; .type 32; .endef
same_text:                              # @same_text
	movq	%rcx, %rsi
	movl	%edx, %edi
# %bb.0:
.LBB1_4:
	addq	$1, %rsi
	testl	%edi, %edi
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB1_5:
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	sibling_blocks                  # -- Begin function sibling_blocks
	.p2align	4
	.def	sibling_blocks; .scl 2; .type 32; .endef
sibling_blocks:                         # @sibling_blocks
	movq	%rcx, %rdi
	movl	%edx, %r8d
# %bb.0:
.LBB14_17:
	leaq	7(%rdi), %rsi
	testl	%r8d, %r8d
	jne	.LBB14_18
# %bb.2:
.LBB14_19:
	addq	$8, %rdi
	addq	%rsi, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB14_18:
	movq	%rsi, %rax
	retq
.Lfunc_end14:
                                        # -- End function


	.text
	.globl	block_local                     # -- Begin function block_local
	.p2align	4
	.def	block_local; .scl 2; .type 32; .endef
block_local:                            # @block_local
	movq	%rcx, %rdi
# %bb.0:
.LBB30_32:
	addq	$3, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end30:
                                        # -- End function



