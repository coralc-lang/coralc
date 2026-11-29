	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$208, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	movl	$3, %r10d
	movd	%r10d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movl	$7, %r10d
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movaps	%xmm1, %xmm2
	paddd	%xmm0, %xmm2
	movaps	%xmm2, %xmm1
	pminud	%xmm0, %xmm1
	pextrd	$2, %xmm1, %edi
	movl	$30, %r10d
	movaps	%xmm1, %xmm2
	pinsrd	$2, %r10d, %xmm2
	pextrd	$2, %xmm2, %esi
	pshufd	$198, %xmm2, %xmm1
	pextrd	$1, %xmm1, %edi
	addl	%edi, %esi
	movl	%esi, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



