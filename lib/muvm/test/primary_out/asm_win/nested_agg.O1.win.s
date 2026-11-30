	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$48, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-15(%rbp), %rsi
	movq	$42, -15(%rbp)
	movq	-15(%rbp), %rsi
	movq	-32(%rbp), %rax
	movq	$9094988921128908188, %r10
	movq	%r10, %xmm15
	ucomisd	%xmm15, %xmm0
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	addl	%edi, %esi
	movl	%esi, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



