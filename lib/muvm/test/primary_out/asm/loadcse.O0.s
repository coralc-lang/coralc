	.att_syntax
	.file "muvm"

	.text
	.globl	red                             # -- Begin function red
	.p2align	4
	.type	red,@function
red:                                    # @red
	.cfi_startproc
	movq	%rdi, %rsi
# %bb.0:
.LBB2_4:
	movq	g(%rip), %rdi
	testq	%rsi, %rsi
	jne	.LBB2_5
# %bb.2:
.LBB2_6:
# %bb.3:
.LBB2_7:
	movq	g(%rip), %rsi
	leaq	(%rdi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB2_5:
	jmp	.LBB2_7
.Lfunc_end2:
	.size	red, .Lfunc_end2-red
	.cfi_endproc
                                        # -- End function


	.text
	.globl	keep                            # -- Begin function keep
	.p2align	4
	.type	keep,@function
keep:                                   # @keep
	.cfi_startproc
	movq	%rdi, %rsi
# %bb.0:
.LBB17_19:
	movq	g(%rip), %rdi
	testq	%rsi, %rsi
	jne	.LBB17_20
# %bb.2:
.LBB17_21:
# %bb.3:
.LBB17_22:
	movq	g(%rip), %rsi
	leaq	(%rdi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB17_20:
	movq	$7, g(%rip)
	jmp	.LBB17_22
.Lfunc_end17:
	.size	keep, .Lfunc_end17-keep
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	g,@object
	.globl	g
g:
	.zero 8
	.size	g, .-g


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

