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
	pushq	%rbx
	pushq	%r12
	subq	$8, %rsp
	movl	%ecx, %ebx
# %bb.0:
.LBB9_11:
	subq	$32, %rsp
	call	fa
	addq	$32, %rsp
	movq	%rax, %r12
	subq	$32, %rsp
	call	fb
	addq	$32, %rsp
	movq	%rax, %rdi
	movq	%rdi, %rsi
	movq	%r12, %r11
	testq	%rbx, %rbx
	cmovne	%r11, %rsi
	movq	%rsi, %rax
	addq	$8, %rsp
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end9:
                                        # -- End function



