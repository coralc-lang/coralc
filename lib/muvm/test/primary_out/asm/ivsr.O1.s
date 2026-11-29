	.att_syntax
	.file "muvm"

	.text
	.globl	strred                          # -- Begin function strred
	.p2align	4
	.type	strred,@function
strred:                                 # @strred
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpl	%esi, %r8d
	jl	.LBB1_6
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	imull	$8, %r8d, %eax
	movq	%rdi, %r9
	movq	%rax, %r11
	movslq	%r11d, %r11
	addq	%r11, %r9
	movl	(%r9), %eax
	addl	$1, %eax
	movl	%eax, (%r9)
	leal	1(%r8), %r9d
	movl	%r9d, %r8d
	jmp	.LBB1_5
.Lfunc_end1:
	.size	strred, .Lfunc_end1-strred
	.cfi_endproc
                                        # -- End function


	.text
	.globl	shlcase                         # -- Begin function shlcase
	.p2align	4
	.type	shlcase,@function
shlcase:                                # @shlcase
	.cfi_startproc
# %bb.0:
.LBB26_29:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB26_30:
	cmpq	%rsi, %r8
	jl	.LBB26_31
# %bb.3:
.LBB26_32:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB26_31:
	movq	%r8, %rax
	shl	$4, %rax
	movq	%rdi, %rcx
	movq	%rax, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	2(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB26_30
.Lfunc_end26:
	.size	shlcase, .Lfunc_end26-shlcase
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

