	.att_syntax
	.file "muvm"

	.text
	.globl	nested                          # -- Begin function nested
	.p2align	4
	.type	nested,@function
nested:                                 # @nested
	.cfi_startproc
# %bb.0:
.LBB1_4:
	cmpq	%rsi, %rdi
	jl	.LBB1_6
# %bb.2:
.LBB1_7:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_6:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	nested, .Lfunc_end1-nested
	.cfi_endproc
                                        # -- End function


	.text
	.globl	swapped                         # -- Begin function swapped
	.p2align	4
	.type	swapped,@function
swapped:                                # @swapped
	.cfi_startproc
	movl	%edx, %r8d
# %bb.0:
.LBB17_21:
	testl	%r8d, %r8d
	jne	.LBB17_22
# %bb.3:
.LBB17_25:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB17_22:
	cmpq	%rsi, %rdi
	jge	.LBB17_25
# %bb.2:
.LBB17_24:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end17:
	.size	swapped, .Lfunc_end17-swapped
	.cfi_endproc
                                        # -- End function


	.text
	.globl	range                           # -- Begin function range
	.p2align	4
	.type	range,@function
range:                                  # @range
	.cfi_startproc
# %bb.0:
.LBB34_37:
	cmpq	$10, %rdi
	jb	.LBB34_38
# %bb.2:
.LBB34_39:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB34_38:
	movq	$2, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end34:
	.size	range, .Lfunc_end34-range
	.cfi_endproc
                                        # -- End function


	.text
	.globl	eqimp                           # -- Begin function eqimp
	.p2align	4
	.type	eqimp,@function
eqimp:                                  # @eqimp
	.cfi_startproc
# %bb.0:
.LBB53_56:
	cmpq	%rsi, %rdi
	je	.LBB53_57
# %bb.2:
.LBB53_58:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB53_57:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end53:
	.size	eqimp, .Lfunc_end53-eqimp
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fcmp                            # -- Begin function fcmp
	.p2align	4
	.type	fcmp,@function
fcmp:                                   # @fcmp
	.cfi_startproc
# %bb.0:
.LBB68_71:
	ucomisd	%xmm1, %xmm0
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	testl	%edi, %edi
	jne	.LBB68_72
# %bb.2:
.LBB68_73:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB68_72:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end68:
	.size	fcmp, .Lfunc_end68-fcmp
	.cfi_endproc
                                        # -- End function


	.text
	.globl	chain                           # -- Begin function chain
	.p2align	4
	.type	chain,@function
chain:                                  # @chain
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB83_87:
	cmpq	%r8, %rsi
	jl	.LBB83_88
# %bb.3:
.LBB83_90:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB83_88:
	cmpq	%rdi, %r8
	jge	.LBB83_90
# %bb.2:
.LBB83_89:
	cmpq	%rdi, %rsi
	setl	%r8b
	movzbl	%r8b, %r8d
	cmpq	%rdi, %rsi
	setge	%sil
	movzbl	%sil, %esi
	leaq	(%r8,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end83:
	.size	chain, .Lfunc_end83-chain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	eqsub                           # -- Begin function eqsub
	.p2align	4
	.type	eqsub,@function
eqsub:                                  # @eqsub
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB121_125:
	cmpq	%r8, %rsi
	je	.LBB121_126
# %bb.3:
.LBB121_128:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB121_126:
	cmpq	%rdi, %r8
	jge	.LBB121_128
# %bb.2:
.LBB121_127:
	cmpq	%rdi, %rsi
	setl	%sil
	movzbl	%sil, %esi
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end121:
	.size	eqsub, .Lfunc_end121-eqsub
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

