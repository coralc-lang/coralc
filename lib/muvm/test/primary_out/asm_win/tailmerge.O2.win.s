	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.def	merge; .scl 2; .type 32; .endef
merge:                                  # @merge
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
	xorl	%eax, %eax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	nomerge                         # -- Begin function nomerge
	.p2align	4
	.def	nomerge; .scl 2; .type 32; .endef
nomerge:                                # @nomerge
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB21_24:
	testq	%rsi, %rsi
	jne	.LBB21_25
# %bb.2:
.LBB21_26:
	movq	(%rdi), %rsi
	addq	$2, %rsi
	movq	%rsi, (%rdi)
# %bb.3:
.LBB21_27:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB21_25:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
	jmp	.LBB21_27
.Lfunc_end21:
                                        # -- End function


	.text
	.globl	phidest                         # -- Begin function phidest
	.p2align	4
	.def	phidest; .scl 2; .type 32; .endef
phidest:                                # @phidest
	movq	%rdx, %rdi
# %bb.0:
.LBB40_43:
	movq	%rdi, %rax
	retq
.Lfunc_end40:
                                        # -- End function


	.text
	.globl	twomerge                        # -- Begin function twomerge
	.p2align	4
	.def	twomerge; .scl 2; .type 32; .endef
twomerge:                               # @twomerge
	movq	%r8, %rsi
	movq	%r9, %rdi
# %bb.0:
.LBB55_60:
	movq	(%rsi), %r8
	addq	$1, %r8
	movq	%r8, (%rsi)
	movq	(%rdi), %rsi
	addq	$2, %rsi
	movq	%rsi, (%rdi)
	xorl	%eax, %eax
	retq
.Lfunc_end55:
                                        # -- End function



