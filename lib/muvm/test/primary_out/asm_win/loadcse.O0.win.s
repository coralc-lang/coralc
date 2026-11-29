	.text
	.globl	red                             # -- Begin function red
	.p2align	4
	.def	red; .scl 2; .type 32; .endef
red:                                    # @red
	movq	%rcx, %rsi
# %bb.0:
.LBB2_4:
	movq	g(%rip), %rdi
	testq	%rsi, %rsi
	jne	.LBB2_5
# %bb.2:
.LBB2_6:
# %bb.3:
.LBB2_7:
	movq	g(%rip), %rsi
	addq	%rsi, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB2_5:
	jmp	.LBB2_7
.Lfunc_end2:
                                        # -- End function


	.text
	.globl	keep                            # -- Begin function keep
	.p2align	4
	.def	keep; .scl 2; .type 32; .endef
keep:                                   # @keep
	movq	%rcx, %rsi
# %bb.0:
.LBB17_19:
	movq	g(%rip), %rdi
	testq	%rsi, %rsi
	jne	.LBB17_20
# %bb.2:
.LBB17_21:
# %bb.3:
.LBB17_22:
	movq	g(%rip), %rsi
	addq	%rsi, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB17_20:
	movq	$7, g(%rip)
	jmp	.LBB17_22
.Lfunc_end17:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g
g:
	.zero 8


