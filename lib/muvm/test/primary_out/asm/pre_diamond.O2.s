	.att_syntax
	.file "muvm"

	.text
	.globl	diamond                         # -- Begin function diamond
	.p2align	4
	.type	diamond,@function
diamond:                                # @diamond
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rdx, %rdi
# %bb.0:
.LBB1_5:
	addq	%rsi, %r8
	movq	%r8, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	diamond, .Lfunc_end1-diamond
	.cfi_endproc
                                        # -- End function


	.text
	.globl	shared_prefix                   # -- Begin function shared_prefix
	.p2align	4
	.type	shared_prefix,@function
shared_prefix:                          # @shared_prefix
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
	movl	%edx, %edi
# %bb.0:
.LBB20_24:
	subq	%r8, %rsi
	leaq	8(%rsi), %r8
	addq	$16, %rsi
	movq	%rsi, %rax
	movq	%r8, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end20:
	.size	shared_prefix, .Lfunc_end20-shared_prefix
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

