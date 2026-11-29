	.text
	.globl	poke                            # -- Begin function poke
	.p2align	4
	.def	poke; .scl 2; .type 32; .endef
poke:                                   # @poke
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB3_4:
	leaq	g(%rip), %r10
	movq	$1, (0(%r10))
	xorl	%eax, %eax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end3:
                                        # -- End function


	.text
	.globl	reader                          # -- Begin function reader
	.p2align	4
	.def	reader; .scl 2; .type 32; .endef
reader:                                 # @reader
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB8_9:
	leaq	g(%rip), %r10
	movq	$1, (0(%r10))
	movq	g(%rip), %rdi
	movq	%rdi, %rax
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	retq
.Lfunc_end8:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g
g:
	.quad 0


