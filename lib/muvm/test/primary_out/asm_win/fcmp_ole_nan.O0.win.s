	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	movq	$9221120237041090560, %r10
	movq	%r10, %xmm15
	movq	$4612811918334230528, %r10
	movq	%r10, %xmm14
	ucomisd	%xmm14, %xmm15
	setbe	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movl	%edi, %eax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end1:
                                        # -- End function



