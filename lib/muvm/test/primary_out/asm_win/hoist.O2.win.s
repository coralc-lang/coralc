	.text
	.globl	hoist                           # -- Begin function hoist
	.p2align	4
	.def	hoist; .scl 2; .type 32; .endef
hoist:                                  # @hoist
	movq	%rdx, %rsi
	movq	%r8, %rdi
	movq	%rcx, %r8
# %bb.0:
.LBB1_5:
	leaq	7(%rsi), %r9
	imulq	$3, %r9
	testq	%r8, %r8
	jne	.LBB1_6
# %bb.2:
.LBB1_7:
	subq	%rsi, %r9
	movq	%r9, (%rdi)
# %bb.3:
.LBB1_8:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_6:
	addq	%rsi, %r9
	movq	%r9, (%rdi)
	jmp	.LBB1_8
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	diff                            # -- Begin function diff
	.p2align	4
	.def	diff; .scl 2; .type 32; .endef
diff:                                   # @diff
	movq	%rcx, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB25_29:
	testq	%rsi, %rsi
	jne	.LBB25_30
# %bb.2:
.LBB25_31:
	addq	$8, %r8
	imulq	$3, %r8
	movq	%r8, (%rdi)
# %bb.3:
.LBB25_32:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB25_30:
	addq	$7, %r8
	imulq	$3, %r8
	movq	%r8, (%rdi)
	jmp	.LBB25_32
.Lfunc_end25:
                                        # -- End function


	.text
	.globl	loadp                           # -- Begin function loadp
	.p2align	4
	.def	loadp; .scl 2; .type 32; .endef
loadp:                                  # @loadp
	movq	%rdx, %rdi
	movq	%r8, %rsi
# %bb.0:
.LBB45_49:
	movq	(%rsi), %r8
	addq	%rdi, %r8
	movq	%r8, (%rsi)
	xorl	%eax, %eax
	retq
.Lfunc_end45:
                                        # -- End function


	.text
	.globl	multipred                       # -- Begin function multipred
	.p2align	4
	.def	multipred; .scl 2; .type 32; .endef
multipred:                              # @multipred
	movq	%rdx, %rsi
	movq	%r9, %rdi
	movq	%rcx, %r9
# %bb.0:
.LBB64_69:
	testq	%r9, %r9
	jne	.LBB64_92
# %bb.1:
.LBB64_70:
	testq	%rsi, %rsi
	jne	.LBB64_92
# %bb.2:
.LBB64_73:
	xorl	%eax, %eax
	retq
# %bb.3:
.LBB64_92:
	addq	$7, %r8
	movq	%r8, (%rdi)
	jmp	.LBB64_73
.Lfunc_end64:
                                        # -- End function



