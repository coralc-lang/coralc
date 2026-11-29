	.att_syntax
	.file "muvm"

	.text
	.globl	diamond                         # -- Begin function diamond
	.p2align	4
	.type	diamond,@function
diamond:                                # @diamond
	.cfi_startproc
	movq	%rdi, %rax
	movq	%rsi, %r9
	movq	%rdx, %rdi
# %bb.0:
.LBB1_5:
	testq	%rax, %rax
	jg	.LBB1_6
# %bb.2:
.LBB1_7:
	leaq	(%rax,%r9,1), %r8
	imulq	%rdi, %r8
	movq	%r8, %rax
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_6:
	leaq	(%rax,%r9,1), %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	jmp	.LBB1_8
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
	movq	%rdi, %r9
	movq	%rsi, %r8
	movl	%edx, %eax
# %bb.0:
.LBB20_24:
	testl	%eax, %eax
	jne	.LBB20_25
# %bb.2:
.LBB20_26:
	movq	%r9, %rsi
	subq	%r8, %rsi
	addq	$16, %rsi
	movq	%rsi, %rax
# %bb.3:
.LBB20_27:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB20_25:
	movq	%r9, %rdi
	subq	%r8, %rdi
	addq	$8, %rdi
	movq	%rdi, %rax
	jmp	.LBB20_27
.Lfunc_end20:
	.size	shared_prefix, .Lfunc_end20-shared_prefix
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

