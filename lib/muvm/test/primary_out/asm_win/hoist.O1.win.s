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
	testq	%r8, %r8
	jne	.LBB1_6
# %bb.2:
.LBB1_7:
	leaq	7(%rsi), %r8
	imulq	$3, %r8
	subq	%rsi, %r8
	movq	%r8, (%rdi)
# %bb.3:
.LBB1_8:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_6:
	leaq	7(%rsi), %r8
	imulq	$3, %r8
	addq	%rsi, %r8
	movq	%r8, (%rdi)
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
	movq	%rdx, %rsi
	movq	%r8, %rdi
	movq	%rcx, %r8
# %bb.0:
.LBB45_49:
	testq	%r8, %r8
	jne	.LBB45_50
# %bb.2:
.LBB45_51:
	movq	(%rdi), %r8
	addq	%rsi, %r8
	movq	%r8, (%rdi)
# %bb.3:
.LBB45_52:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB45_50:
	movq	(%rdi), %r8
	addq	%rsi, %r8
	movq	%r8, (%rdi)
	jmp	.LBB45_52
.Lfunc_end45:
                                        # -- End function


	.text
	.globl	multipred                       # -- Begin function multipred
	.p2align	4
	.def	multipred; .scl 2; .type 32; .endef
multipred:                              # @multipred
	movq	%rcx, %rsi
	movq	%r9, %rdi
	movq	%r8, %r9
	movq	%rdx, %r8
# %bb.0:
.LBB64_69:
	testq	%rsi, %rsi
	jne	.LBB64_71
# %bb.1:
.LBB64_70:
	testq	%r8, %r8
	jne	.LBB64_72
# %bb.4:
.LBB64_73:
	xorl	%eax, %eax
	retq
# %bb.2:
.LBB64_71:
	addq	$7, %r9
	movq	%r9, (%rdi)
	jmp	.LBB64_73
# %bb.3:
.LBB64_72:
	addq	$7, %r9
	movq	%r9, (%rdi)
	jmp	.LBB64_73
.Lfunc_end64:
                                        # -- End function



