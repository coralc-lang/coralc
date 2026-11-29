	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movq	$4609434218613702656, %r10
	movq	%r10, %xmm15
	movq	$4612811918334230528, %r10
	movq	%r10, %xmm14
	ucomisd	%xmm14, %xmm15
	setbe	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

