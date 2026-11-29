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
	leaq	-16(%rbp), %r11
	movq	$42, (%r11)
	leaq	-16(%rbp), %r11
	movl	(%r11), %edi
	leaq	-24(%rbp), %r11
	movq	(%r11), %rax
	movq	$4607182418800017408, %r10
	movq	%r10, %xmm15
	ucomisd	%xmm15, %xmm0
	setb	%sil
	setnp	%r10b
	andb	%r10b, %sil
	movzbl	%sil, %esi
	addl	%esi, %edi
	movl	%edi, %eax
	movdqa	0(%rsp), %xmm15
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



