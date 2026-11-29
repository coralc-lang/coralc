	.text
	.globl	nested                          # -- Begin function nested
	.p2align	4
	.def	nested; .scl 2; .type 32; .endef
nested:                                 # @nested
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	cmpq	%rsi, %rdi
	jl	.LBB1_6
# %bb.2:
.LBB1_7:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB1_6:
	xorl	%eax, %eax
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
# %bb.3:
.LBB17_25:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB17_22:
	cmpq	%rsi, %rdi
	jge	.LBB17_25
# %bb.2:
.LBB17_24:
	movq	$1, %rax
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
	movq	$2, %rax
	retq
.Lfunc_end34:
                                        # -- End function


	.text
	.globl	eqimp                           # -- Begin function eqimp
	.p2align	4
	.def	eqimp; .scl 2; .type 32; .endef
eqimp:                                  # @eqimp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB53_56:
	cmpq	%rsi, %rdi
	je	.LBB53_57
# %bb.2:
.LBB53_58:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB53_57:
	movq	$1, %rax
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
	movq	%rdi, %rax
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
	movq	%rdx, %rdi
	movq	%r8, %rsi
	movq	%rcx, %r8
# %bb.0:
.LBB83_87:
	cmpq	%rdi, %r8
	jl	.LBB83_88
# %bb.3:
.LBB83_90:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB83_88:
	cmpq	%rsi, %rdi
	jge	.LBB83_90
# %bb.2:
.LBB83_89:
	movq	$1, %rax
	retq
.Lfunc_end83:
                                        # -- End function


	.text
	.globl	uchain                          # -- Begin function uchain
	.p2align	4
	.def	uchain; .scl 2; .type 32; .endef
uchain:                                 # @uchain
	movq	%rdx, %rdi
	movq	%r8, %rsi
	movq	%rcx, %r8
# %bb.0:
.LBB102_106:
	cmpq	%rdi, %r8
	jb	.LBB102_107
# %bb.3:
.LBB102_109:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB102_107:
	cmpq	%rsi, %rdi
	ja	.LBB102_109
# %bb.2:
.LBB102_108:
	movq	$2, %rax
	retq
.Lfunc_end102:
                                        # -- End function



