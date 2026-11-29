	.att_syntax
	.file "muvm"

	.text
	.globl	ld_diamond                      # -- Begin function ld_diamond
	.p2align	4
	.type	ld_diamond,@function
ld_diamond:                             # @ld_diamond
	.cfi_startproc
	movl	%esi, %r9d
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
	leaq	(%r9,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB2_6:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, %r9
	jmp	.LBB2_8
.Lfunc_end2:
	.size	ld_diamond, .Lfunc_end2-ld_diamond
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ld_clobber                      # -- Begin function ld_clobber
	.p2align	4
	.type	ld_clobber,@function
ld_clobber:                             # @ld_clobber
	.cfi_startproc
	movl	%esi, %r9d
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
	leaq	(%r9,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB22_26:
	movq	(%rdi), %rsi
	addq	$1, %rsi
	movq	%rsi, %r9
	jmp	.LBB22_28
.Lfunc_end22:
	.size	ld_clobber, .Lfunc_end22-ld_clobber
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	counter,@object
	.globl	counter
counter:
	.zero 8
	.size	counter, .-counter


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

