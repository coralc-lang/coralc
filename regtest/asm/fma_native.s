	.att_syntax
	.file "muvm"

	.text
	.globl	fma_f                           # -- Begin function fma_f
	.p2align	4
	.type	fma_f,@function
fma_f:                                  # @fma_f
	.cfi_startproc
# %bb.0:
.LBB1_5:
	movaps	%xmm2, %xmm3
	vfmadd231ss	%xmm1, %xmm0, %xmm3
	movaps	%xmm3, %xmm0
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
# %bb.0:
.LBB8_12:
	movaps	%xmm2, %xmm3
	vfmadd231sd	%xmm1, %xmm0, %xmm3
	movaps	%xmm3, %xmm0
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
	movl	$0, %r10d
	movd	%r10d, %xmm0
	movl	$0, %r10d
	movd	%r10d, %xmm15
	addss	%xmm15, %xmm0
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

