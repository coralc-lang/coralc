	.text
	.globl	sq1                             # -- Begin function sq1
	.p2align	4
	.def	sq1; .scl 2; .type 32; .endef
sq1:                                    # @sq1
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	cube1                           # -- Begin function cube1
	.p2align	4
	.def	cube1; .scl 2; .type 32; .endef
cube1:                                  # @cube1
	movq	%rcx, %rdi
# %bb.0:
.LBB11_13:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end11:
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.def	use; .scl 2; .type 32; .endef
use:                                    # @use
# %bb.0:
.LBB23_24:
	movq	$72, %rax
	retq
.Lfunc_end23:
                                        # -- End function



