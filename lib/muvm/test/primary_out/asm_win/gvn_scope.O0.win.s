	.text
	.globl	same_text                       # -- Begin function same_text
	.p2align	4
	.def	same_text; .scl 2; .type 32; .endef
same_text:                              # @same_text
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB1_4:
	leaq	1(%rdi), %r8
	testl	%esi, %esi
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB1_5:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	sibling_blocks                  # -- Begin function sibling_blocks
	.p2align	4
	.def	sibling_blocks; .scl 2; .type 32; .endef
sibling_blocks:                         # @sibling_blocks
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB14_17:
	testl	%esi, %esi
	jne	.LBB14_18
# %bb.2:
.LBB14_19:
	leaq	7(%rdi), %rsi
	addq	$8, %rdi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB14_18:
	leaq	7(%rdi), %rsi
	addq	$8, %rdi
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
	leaq	3(%rdi), %rsi
	leaq	3(%rdi), %rsi
	addq	$3, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end30:
                                        # -- End function



