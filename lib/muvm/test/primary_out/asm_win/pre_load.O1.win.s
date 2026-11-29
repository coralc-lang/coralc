	.text
	.globl	ld_diamond                      # -- Begin function ld_diamond
	.p2align	4
	.def	ld_diamond; .scl 2; .type 32; .endef
ld_diamond:                             # @ld_diamond
	movq	%rcx, %rdi
	movl	%edx, %r9d
# %bb.0:
.LBB2_5:
	testl	%r9d, %r9d
	jne	.LBB2_6
# %bb.2:
.LBB2_7:
	movq	(%rdi), %r8
	addq	$2, %r8
	movq	%r8, %r9
# %bb.3:
.LBB2_8:
	movq	(%rdi), %rdi
	addq	%r9, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB2_6:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, %r9
	jmp	.LBB2_8
.Lfunc_end2:
                                        # -- End function


	.text
	.globl	ld_clobber                      # -- Begin function ld_clobber
	.p2align	4
	.def	ld_clobber; .scl 2; .type 32; .endef
ld_clobber:                             # @ld_clobber
	movq	%rcx, %rdi
	movl	%edx, %r9d
# %bb.0:
.LBB22_25:
	testl	%r9d, %r9d
	jne	.LBB22_26
# %bb.2:
.LBB22_27:
	movq	$1, counter(%rip)
	movq	(%rdi), %r8
	addq	$2, %r8
	movq	%r8, %r9
# %bb.3:
.LBB22_28:
	movq	(%rdi), %rdi
	addq	%r9, %rdi
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB22_26:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, %r9
	jmp	.LBB22_28
.Lfunc_end22:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	counter
counter:
	.zero 8


