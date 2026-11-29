	.att_syntax
	.file "muvm"

	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.type	merge,@function
merge:                                  # @merge
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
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
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
	jmp	.LBB1_7
.Lfunc_end1:
	.size	merge, .Lfunc_end1-merge
	.cfi_endproc
                                        # -- End function


	.text
	.globl	nomerge                         # -- Begin function nomerge
	.p2align	4
	.type	nomerge,@function
nomerge:                                # @nomerge
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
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
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB21_25:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, (%rdi)
	jmp	.LBB21_27
.Lfunc_end21:
	.size	nomerge, .Lfunc_end21-nomerge
	.cfi_endproc
                                        # -- End function


	.text
	.globl	phidest                         # -- Begin function phidest
	.p2align	4
	.type	phidest,@function
phidest:                                # @phidest
	.cfi_startproc
	movq	%rdi, %r9
	movq	%rsi, %rdi
# %bb.0:
.LBB40_43:
	testq	%r9, %r9
	jne	.LBB40_44
# %bb.2:
.LBB40_45:
	movq	(%rdi), %r8
	movq	%r8, %rax
# %bb.3:
.LBB40_46:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB40_44:
	movq	(%rdi), %rsi
	movq	%rsi, %rax
	jmp	.LBB40_46
.Lfunc_end40:
	.size	phidest, .Lfunc_end40-phidest
	.cfi_endproc
                                        # -- End function


	.text
	.globl	twomerge                        # -- Begin function twomerge
	.p2align	4
	.type	twomerge,@function
twomerge:                               # @twomerge
	.cfi_startproc
	movq	%rdi, %r9
	movq	%rdx, %r8
	movq	%rcx, %rdi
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
	.cfi_def_cfa %rsp, 8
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
	.size	twomerge, .Lfunc_end55-twomerge
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

