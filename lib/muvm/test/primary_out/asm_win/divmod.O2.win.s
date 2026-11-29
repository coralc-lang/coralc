	.text
	.globl	divrem3                         # -- Begin function divrem3
	.p2align	4
	.def	divrem3; .scl 2; .type 32; .endef
divrem3:                                # @divrem3
	movq	%rcx, %r8
	movq	%rdx, %r9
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
	addq	%r8, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	urem_fused3                     # -- Begin function urem_fused3
	.p2align	4
	.def	urem_fused3; .scl 2; .type 32; .endef
urem_fused3:                            # @urem_fused3
	movq	%rcx, %r8
	movq	%rdx, %r9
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
	addq	%r8, %rsi
	movq	%rsi, %rax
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



