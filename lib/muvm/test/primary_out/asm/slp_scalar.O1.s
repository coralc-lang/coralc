	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$192, %rsp
# %bb.0:
.LBB1_2:
	movq	-64(%rbp), %rax
	movq	-128(%rbp), %r9
	addq	%r9, %rax
	movq	%rax, -192(%rbp)
	movq	-48(%rbp), %r8
	movq	-112(%rbp), %rsi
	addq	%rsi, %r8
	movq	%r8, -176(%rbp)
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

