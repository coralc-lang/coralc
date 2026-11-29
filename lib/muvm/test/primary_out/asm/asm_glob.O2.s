	.att_syntax
	.file "muvm"

	.text
	.globl	poke                            # -- Begin function poke
	.p2align	4
	.type	poke,@function
poke:                                   # @poke
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB3_4:
	leaq	g(%rip), %r10
	movq	$1, (0(%r10))
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end3:
	.size	poke, .Lfunc_end3-poke
	.cfi_endproc
                                        # -- End function


	.text
	.globl	reader                          # -- Begin function reader
	.p2align	4
	.type	reader,@function
reader:                                 # @reader
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB8_9:
	leaq	g(%rip), %r10
	movq	$1, (0(%r10))
	movq	g(%rip), %rax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	reader, .Lfunc_end8-reader
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	g,@object
	.globl	g
g:
	.quad 0
	.size	g, .-g


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

