	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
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
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end1:
                                        # -- End function



