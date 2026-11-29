	.att_syntax
	.file "muvm"

	.text
	.globl	divrem3                         # -- Begin function divrem3
	.p2align	4
	.type	divrem3,@function
divrem3:                                # @divrem3
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.0:
.LBB1_4:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rax, %rdi
	imulq	$10, %rdi, %rax
	leaq	(%rdi,%rax,1), %rsi
	imulq	%r9, %rdi
	subq	%rdi, %r8
	leaq	(%rsi,%r8,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	divrem3, .Lfunc_end1-divrem3
	.cfi_endproc
                                        # -- End function


	.text
	.globl	urem_fused3                     # -- Begin function urem_fused3
	.p2align	4
	.type	urem_fused3,@function
urem_fused3:                            # @urem_fused3
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.0:
.LBB12_15:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	%r9, %r10
	divq	%r10
	movq	%rax, %rdi
	imulq	$10, %rdi, %rax
	leaq	(%rdi,%rax,1), %rsi
	imulq	%r9, %rdi
	subq	%rdi, %r8
	leaq	(%rsi,%r8,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end12:
	.size	urem_fused3, .Lfunc_end12-urem_fused3
	.cfi_endproc
                                        # -- End function


	.text
	.globl	no_fusion_single_use            # -- Begin function no_fusion_single_use
	.p2align	4
	.type	no_fusion_single_use,@function
no_fusion_single_use:                   # @no_fusion_single_use
	.cfi_startproc
	movq	%rsi, %r8
# %bb.0:
.LBB22_25:
	movq	%rdi, %rax
	cqo
	movq	%r8, %r10
	idivq	%r10
	movq	%rax, %r9
	movq	%rdx, %rsi
	leaq	(%r9,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	no_fusion_single_use, .Lfunc_end22-no_fusion_single_use
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

