	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %r10
	cvtsi2sd	%r10, %xmm0
	movaps	%xmm0, %xmm1
	movq	$4611686018427387904, %r10
	movq	%r10, %xmm15
	mulsd	%xmm15, %xmm1
	movq	$4616189618054758400, %r10
	movq	%r10, %xmm15
	addsd	%xmm15, %xmm1
	movq	$4602678819172646912, %r10
	movq	%r10, %xmm15
	addsd	%xmm15, %xmm0
	ucomisd	%xmm0, %xmm1
	seta	%dil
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

