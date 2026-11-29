	.att_syntax
	.file "muvm"

	.text
	.globl	pure                            # -- Begin function pure
	.p2align	4
	.type	pure,@function
pure:                                   # @pure
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	pure, .Lfunc_end1-pure
	.cfi_endproc
                                        # -- End function


	.text
	.globl	caller                          # -- Begin function caller
	.p2align	4
	.type	caller,@function
caller:                                 # @caller
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbx
# %bb.0:
.LBB5_7:
	movq	(%rbx), %r12
	movq	$7, %rdi
	call	pure
	movq	%rax, %rdi
	movq	(%rbx), %rsi
	leaq	(%r12,%rsi,1), %r8
	leaq	(%r8,%rdi,1), %rax
	addq	$8, %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end5:
	.size	caller, .Lfunc_end5-caller
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

