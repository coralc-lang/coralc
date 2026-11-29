	.att_syntax
	.file "muvm"

	.text
	.globl	t                               # -- Begin function t
	.p2align	4
	.type	t,@function
t:                                      # @t
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movl	%edi, %eax
	cltd
	movl	$8, %r10d
	idivl	%r10d
	movl	%edi, %eax
	cltd
	movl	$8, %r10d
	idivl	%r10d
	movl	%edx, %r8d
	movl	%edi, %eax
	xorl	%edx, %edx
	movl	$16, %r10d
	divl	%r10d
	movl	%eax, %r9d
	movl	%edx, %esi
	addl	%r8d, %eax
	addl	%esi, %r9d
	addl	%r9d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	t, .Lfunc_end1-t
	.cfi_endproc
                                        # -- End function


	.text
	.globl	negdiv                          # -- Begin function negdiv
	.p2align	4
	.type	negdiv,@function
negdiv:                                 # @negdiv
	.cfi_startproc
# %bb.0:
.LBB14_16:
	movl	%edi, %eax
	cltd
	movl	$4294967288, %r10d
	idivl	%r10d
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	negdiv, .Lfunc_end14-negdiv
	.cfi_endproc
                                        # -- End function


	.text
	.globl	wide                            # -- Begin function wide
	.p2align	4
	.type	wide,@function
wide:                                   # @wide
	.cfi_startproc
# %bb.0:
.LBB20_22:
	movq	%rdi, %rax
	cqo
	movq	$1024, %r10
	idivq	%r10
	movq	%rax, %r8
	movq	%rdx, %rsi
	leaq	(%r8,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end20:
	.size	wide, .Lfunc_end20-wide
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

