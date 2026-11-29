	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	$4609434218613702656, %r10
	movq	%r10, %xmm15
	addsd	%xmm15, %xmm0
	movq	$4621819117588971520, %r10
	movq	%r10, %xmm15
	ucomisd	%xmm15, %xmm0
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movq	$4611686018427387904, %r10
	movq	%r10, %xmm15
	mulsd	%xmm15, %xmm0
	movq	$4613937818241073152, %r10
	movq	%r10, %xmm15
	addsd	%xmm15, %xmm0
	testl	%edi, %edi
	jne	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

