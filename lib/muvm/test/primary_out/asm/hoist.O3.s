	.att_syntax
	.file "muvm"

	.text
	.globl	hoist                           # -- Begin function hoist
	.p2align	4
	.type	hoist,@function
hoist:                                  # @hoist
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rdx, %rdi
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
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_6:
	addq	%rsi, %r9
	movq	%r9, (%rdi)
	jmp	.LBB1_8
.Lfunc_end1:
	.size	hoist, .Lfunc_end1-hoist
	.cfi_endproc
                                        # -- End function


	.text
	.globl	diff                            # -- Begin function diff
	.p2align	4
	.type	diff,@function
diff:                                   # @diff
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
	movq	%rdx, %rdi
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
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB25_30:
	addq	$7, %r8
	imulq	$3, %r8
	movq	%r8, (%rdi)
	jmp	.LBB25_32
.Lfunc_end25:
	.size	diff, .Lfunc_end25-diff
	.cfi_endproc
                                        # -- End function


	.text
	.globl	loadp                           # -- Begin function loadp
	.p2align	4
	.type	loadp,@function
loadp:                                  # @loadp
	.cfi_startproc
	movq	%rsi, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB45_49:
	movq	(%rsi), %r8
	addq	%rdi, %r8
	movq	%r8, (%rsi)
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end45:
	.size	loadp, .Lfunc_end45-loadp
	.cfi_endproc
                                        # -- End function


	.text
	.globl	multipred                       # -- Begin function multipred
	.p2align	4
	.type	multipred,@function
multipred:                              # @multipred
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdx, %r9
	movq	%rdi, %rsi
	movq	%rcx, %rdi
# %bb.0:
.LBB64_69:
	testq	%rsi, %rsi
	jne	.LBB64_92
# %bb.1:
.LBB64_70:
	testq	%r8, %r8
	jne	.LBB64_92
# %bb.2:
.LBB64_73:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB64_92:
	addq	$7, %r9
	movq	%r9, (%rdi)
	jmp	.LBB64_73
.Lfunc_end64:
	.size	multipred, .Lfunc_end64-multipred
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

