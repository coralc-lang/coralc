	.att_syntax
	.file "muvm"

	.text
	.globl	fma_f                           # -- Begin function fma_f
	.p2align	4
	.type	fma_f,@function
fma_f:                                  # @fma_f
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB1_5:
	subq	$48, %rsp
	movss	%xmm0, %xmm15
	movups	%xmm15, 0(%rsp)
	movss	%xmm1, %xmm15
	movups	%xmm15, 16(%rsp)
	movss	%xmm2, %xmm15
	movups	%xmm15, 32(%rsp)
	movss	0(%rsp), %xmm0
	movss	16(%rsp), %xmm1
	movss	32(%rsp), %xmm2
	call	fmaf@PLT
	movaps	%xmm0, %xmm3
	addq	$48, %rsp
	movss	%xmm3, %xmm0
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	fma_f, .Lfunc_end1-fma_f
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fma_d                           # -- Begin function fma_d
	.p2align	4
	.type	fma_d,@function
fma_d:                                  # @fma_d
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB8_12:
	subq	$48, %rsp
	movsd	%xmm0, %xmm15
	movups	%xmm15, 0(%rsp)
	movsd	%xmm1, %xmm15
	movups	%xmm15, 16(%rsp)
	movsd	%xmm2, %xmm15
	movups	%xmm15, 32(%rsp)
	movsd	0(%rsp), %xmm0
	movsd	16(%rsp), %xmm1
	movsd	32(%rsp), %xmm2
	call	fma@PLT
	movaps	%xmm0, %xmm3
	addq	$48, %rsp
	movsd	%xmm3, %xmm0
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	fma_d, .Lfunc_end8-fma_d
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB15_16:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

