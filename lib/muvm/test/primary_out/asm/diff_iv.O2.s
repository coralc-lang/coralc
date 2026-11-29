	.att_syntax
	.file "muvm"

	.text
	.globl	diviv                           # -- Begin function diviv
	.p2align	4
	.type	diviv,@function
diviv:                                  # @diviv
	.cfi_startproc
# %bb.0:
.LBB1_4:
	movq	(%rsi), %r8
	leaq	8(%rsi), %rsi
	xorl	%r9d, %r9d
	movq	%rsi, %rcx
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %r9
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	%r8, (%rcx)
	leaq	1(%r9), %rax
	leaq	64(%rcx), %rdx
	movq	%rax, %r9
	movq	%rdx, %rcx
	jmp	.LBB1_5
.Lfunc_end1:
	.size	diviv, .Lfunc_end1-diviv
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

