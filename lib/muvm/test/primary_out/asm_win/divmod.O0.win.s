	.text
	.globl	divrem3                         # -- Begin function divrem3
	.p2align	4
	.def	divrem3; .scl 2; .type 32; .endef
divrem3:                                # @divrem3
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	movq	%rdi, %rax
	cqo
	movq	%rsi, %r10
	idivq	%r10
	movq	%rax, %r8
	imulq	$10, %r8, %r9
	addq	%r9, %r8
	movq	%rdi, %rax
	cqo
	movq	%rsi, %r10
	idivq	%r10
	movq	%rdx, %r9
	leaq	(%r8,%r9,1), %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	urem_fused3                     # -- Begin function urem_fused3
	.p2align	4
	.def	urem_fused3; .scl 2; .type 32; .endef
urem_fused3:                            # @urem_fused3
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB12_15:
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	%rsi, %r10
	divq	%r10
	movq	%rax, %r8
	imulq	$10, %r8, %r9
	addq	%r9, %r8
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	%rsi, %r10
	divq	%r10
	movq	%rdx, %r9
	leaq	(%r8,%r9,1), %rax
	retq
.Lfunc_end12:
                                        # -- End function


	.text
	.globl	no_fusion_single_use            # -- Begin function no_fusion_single_use
	.p2align	4
	.def	no_fusion_single_use; .scl 2; .type 32; .endef
no_fusion_single_use:                   # @no_fusion_single_use
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB22_25:
	movq	%rdi, %rax
	cqo
	movq	%r8, %r10
	idivq	%r10
	movq	%rax, %r9
	movq	%rdx, %rsi
	leaq	(%r9,%rsi,1), %rax
	retq
.Lfunc_end22:
                                        # -- End function



