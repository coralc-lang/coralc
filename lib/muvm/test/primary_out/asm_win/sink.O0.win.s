	.text
	.globl	edge                            # -- Begin function edge
	.p2align	4
	.def	edge; .scl 2; .type 32; .endef
edge:                                   # @edge
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	movq	%rdi, %rsi
	imulq	%r8, %rsi
	addq	$1, %rdi
# %bb.1:
.LBB1_5:
	addq	%rsi, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	inblock                         # -- Begin function inblock
	.p2align	4
	.def	inblock; .scl 2; .type 32; .endef
inblock:                                # @inblock
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB12_15:
	addq	$1, %rsi
	movq	(%rdi), %rdi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end12:
                                        # -- End function



