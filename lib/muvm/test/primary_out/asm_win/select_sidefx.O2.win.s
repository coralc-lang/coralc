	.text
	.globl	fa                              # -- Begin function fa
	.p2align	4
	.def	fa; .scl 2; .type 32; .endef
fa:                                     # @fa
# %bb.0:
.LBB1_2:
	movq	$11, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	fb                              # -- Begin function fb
	.p2align	4
	.def	fb; .scl 2; .type 32; .endef
fb:                                     # @fb
# %bb.0:
.LBB5_6:
	movq	$22, %rax
	retq
.Lfunc_end5:
                                        # -- End function


	.text
	.globl	pick                            # -- Begin function pick
	.p2align	4
	.def	pick; .scl 2; .type 32; .endef
pick:                                   # @pick
	movl	%ecx, %edi
# %bb.0:
.LBB9_11:
	movq	$22, %rsi
	movq	$11, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end9:
                                        # -- End function



