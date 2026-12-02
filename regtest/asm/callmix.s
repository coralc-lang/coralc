	.att_syntax
	.file "muvm"

	.text
	.globl	sink                            # -- Begin function sink
	.p2align	4
	.type	sink,@function
sink:                                   # @sink
	.cfi_startproc
	movaps	%xmm0, %xmm15
	movaps	%xmm2, %xmm0
	movaps	%xmm15, %xmm2
# %bb.0:
.LBB1_10:
	addsd	%xmm1, %xmm2
	addsd	%xmm0, %xmm2
	movsd	%xmm2, %xmm0
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sink, .Lfunc_end1-sink
	.cfi_endproc
                                        # -- End function


	.text
	.globl	many                            # -- Begin function many
	.p2align	4
	.type	many,@function
many:                                   # @many
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movq	%rdi, %r8
	movq	32(%rbp), %rsi
	movq	40(%rbp), %rdi
# %bb.0:
.LBB14_25:
	addq	%rsi, %r8
	leaq	(%r8,%rdi,1), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	many, .Lfunc_end14-many
	.cfi_endproc
                                        # -- End function


	.text
	.globl	vecarg                          # -- Begin function vecarg
	.p2align	4
	.type	vecarg,@function
vecarg:                                 # @vecarg
	.cfi_startproc
# %bb.0:
.LBB29_32:
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end29:
	.size	vecarg, .Lfunc_end29-vecarg
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB34_35:
	.pushsection	.rodata
.Lfp34_0:
	.quad 4620130267728707584
	.popsection
	movsd	.Lfp34_0(%rip), %xmm15
	cvttsd2si	%xmm15, %rdi
	addq	$20, %rdi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end34:
	.size	main, .Lfunc_end34-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

