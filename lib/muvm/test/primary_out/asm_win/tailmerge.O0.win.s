	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.def	merge; .scl 2; .type 32; .endef
merge:                                  # @merge
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	testq	%rsi, %rsi
	jne	.LBB1_5
# %bb.2:
.LBB1_6:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_5:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
	jmp	.LBB1_7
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
	movq	%rcx, %r9
	movq	%rdx, %rdi
# %bb.0:
.LBB40_43:
	testq	%r9, %r9
	jne	.LBB40_44
# %bb.2:
.LBB40_45:
	movq	(%rdi), %r8
	movq	%r8, %rdi
# %bb.3:
.LBB40_46:
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB40_44:
	movq	(%rdi), %rsi
	movq	%rsi, %rdi
	jmp	.LBB40_46
.Lfunc_end40:
                                        # -- End function


	.text
	.globl	twomerge                        # -- Begin function twomerge
	.p2align	4
	.def	twomerge; .scl 2; .type 32; .endef
twomerge:                               # @twomerge
	movq	%rdx, %rsi
	movq	%r9, %rdi
	movq	%rcx, %r9
# %bb.0:
.LBB55_60:
	testq	%r9, %r9
	jne	.LBB55_61
# %bb.2:
.LBB55_62:
	movq	(%r8), %r9
	addq	$1, %r9
	movq	%r9, (%r8)
# %bb.3:
.LBB55_63:
	testq	%rsi, %rsi
	jne	.LBB55_64
# %bb.5:
.LBB55_65:
	movq	(%rdi), %rsi
	addq	$2, %rsi
	movq	%rsi, (%rdi)
# %bb.6:
.LBB55_66:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB55_61:
	movq	(%r8), %r9
	addq	$1, %r9
	movq	%r9, (%r8)
	jmp	.LBB55_63
# %bb.4:
.LBB55_64:
	movq	(%rdi), %rsi
	addq	$2, %rsi
	movq	%rsi, (%rdi)
	jmp	.LBB55_66
.Lfunc_end55:
                                        # -- End function



