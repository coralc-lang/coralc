	.att_syntax
	.file "muvm"

	.text
	.globl	t                               # -- Begin function t
	.p2align	4
	.type	t,@function
t:                                      # @t
	.cfi_startproc
	movl	%edi, %r8d
# %bb.0:
.LBB1_3:
	movl	%r8d, %edi
	sar	$31, %edi
	movl	%edi, %r9d
	andl	$7, %r9d
	leal	(%r8,%r9,1), %edi
	movl	%edi, %esi
	sar	$3, %esi
	andl	$7, %edi
	movl	%edi, %eax
	subl	%r9d, %eax
	movl	%r8d, %edi
	shr	$4, %edi
	andl	$15, %r8d
	addl	%esi, %eax
	addl	%edi, %r8d
	addl	%r8d, %eax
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
	movq	%rdi, %rsi
# %bb.0:
.LBB20_22:
	movq	%rsi, %rdi
	sar	$63, %rdi
	andq	$1023, %rdi
	addq	%rdi, %rsi
	movq	%rsi, %r8
	sar	$10, %r8
	andq	$1023, %rsi
	subq	%rdi, %rsi
	leaq	(%rsi,%r8,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end20:
	.size	wide, .Lfunc_end20-wide
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

