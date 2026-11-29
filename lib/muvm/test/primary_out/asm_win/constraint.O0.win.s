	.text
	.globl	nested                          # -- Begin function nested
	.p2align	4
	.def	nested; .scl 2; .type 32; .endef
nested:                                 # @nested
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB1_4:
	cmpq	%rdi, %rsi
	jl	.LBB1_5
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %rsi
	jge	.LBB1_7
# %bb.2:
.LBB1_6:
	cmpq	%rdi, %rsi
	setge	%sil
	movzbl	%sil, %esi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	swapped                         # -- Begin function swapped
	.p2align	4
	.def	swapped; .scl 2; .type 32; .endef
swapped:                                # @swapped
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB17_21:
	testl	%r8d, %r8d
	jne	.LBB17_22
# %bb.2:
.LBB17_23:
# %bb.4:
.LBB17_25:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB17_22:
	cmpq	%rsi, %rdi
	jge	.LBB17_25
# %bb.3:
.LBB17_24:
	cmpq	%rdi, %rsi
	setg	%sil
	movzbl	%sil, %esi
	movq	%rsi, %rax
	retq
.Lfunc_end17:
                                        # -- End function


	.text
	.globl	range                           # -- Begin function range
	.p2align	4
	.def	range; .scl 2; .type 32; .endef
range:                                  # @range
	movq	%rcx, %rdi
# %bb.0:
.LBB34_37:
	cmpq	$10, %rdi
	jb	.LBB34_38
# %bb.2:
.LBB34_39:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB34_38:
	cmpq	$10, %rdi
	setbe	%r8b
	movzbl	%r8b, %r8d
	cmpq	$10, %rdi
	setne	%sil
	movzbl	%sil, %esi
	cmpq	$10, %rdi
	setae	%dil
	movzbl	%dil, %edi
	addq	%rsi, %r8
	leaq	(%r8,%rdi,1), %rax
	retq
.Lfunc_end34:
                                        # -- End function


	.text
	.globl	eqimp                           # -- Begin function eqimp
	.p2align	4
	.def	eqimp; .scl 2; .type 32; .endef
eqimp:                                  # @eqimp
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB53_56:
	cmpq	%rdi, %rsi
	je	.LBB53_57
# %bb.2:
.LBB53_58:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB53_57:
	cmpq	%rdi, %rsi
	setle	%r8b
	movzbl	%r8b, %r8d
	cmpq	%rdi, %rsi
	setb	%sil
	movzbl	%sil, %esi
	leaq	(%r8,%rsi,1), %rax
	retq
.Lfunc_end53:
                                        # -- End function


	.text
	.globl	fcmp                            # -- Begin function fcmp
	.p2align	4
	.def	fcmp; .scl 2; .type 32; .endef
fcmp:                                   # @fcmp
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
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
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
# %bb.1:
.LBB68_72:
	ucomisd	%xmm1, %xmm0
	setb	%sil
	setnp	%r10b
	andb	%r10b, %sil
	movzbl	%sil, %esi
	ucomisd	%xmm1, %xmm0
	setae	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end68:
                                        # -- End function


	.text
	.globl	chain                           # -- Begin function chain
	.p2align	4
	.def	chain; .scl 2; .type 32; .endef
chain:                                  # @chain
	movq	%rcx, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB83_87:
	cmpq	%r8, %rsi
	jl	.LBB83_88
# %bb.3:
.LBB83_90:
	xorl	%eax, %eax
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
	retq
.Lfunc_end83:
                                        # -- End function


	.text
	.globl	uchain                          # -- Begin function uchain
	.p2align	4
	.def	uchain; .scl 2; .type 32; .endef
uchain:                                 # @uchain
	movq	%rcx, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB102_106:
	cmpq	%r8, %rsi
	jb	.LBB102_107
# %bb.3:
.LBB102_109:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB102_107:
	cmpq	%rdi, %r8
	ja	.LBB102_109
# %bb.2:
.LBB102_108:
	cmpq	%rdi, %rsi
	setb	%r8b
	movzbl	%r8b, %r8d
	cmpq	%rdi, %rsi
	setbe	%sil
	movzbl	%sil, %esi
	leaq	(%r8,%rsi,1), %rax
	retq
.Lfunc_end102:
                                        # -- End function


	.text
	.globl	eqsub                           # -- Begin function eqsub
	.p2align	4
	.def	eqsub; .scl 2; .type 32; .endef
eqsub:                                  # @eqsub
	movq	%rcx, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB121_125:
	cmpq	%r8, %rsi
	je	.LBB121_126
# %bb.3:
.LBB121_128:
	xorl	%eax, %eax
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
	movq	%rsi, %rax
	retq
.Lfunc_end121:
                                        # -- End function



