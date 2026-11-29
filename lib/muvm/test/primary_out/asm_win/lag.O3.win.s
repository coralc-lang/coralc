	.text
	.globl	lag                             # -- Begin function lag
	.p2align	4
	.def	lag; .scl 2; .type 32; .endef
lag:                                    # @lag
	pushq	%rbx
	pushq	%r12
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	xorl	%r10d, %r10d
	cmpq	%rsi, %r10
	jae	.Lphi1_45_f
	jmp	.LBB1_35
.Lphi1_45_f:
	xorl	%edx, %edx
# %bb.5:
.LBB1_41:
	xorl	%r12d, %r12d
	movq	$7, %rax
	movq	%rdx, %rcx
	movq	%rdi, %r8
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r12
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB1_6:
	leaq	1(%rcx), %rbx
	movq	%rbx, (%r8)
	leaq	(%rax,%rbx,1), %rcx
	leaq	1(%r12), %rax
	leaq	64(%r8), %r9
	movq	%rax, %r12
	movq	%rcx, %rax
	movq	%rbx, %rcx
	movq	%r9, %r8
	jmp	.LBB1_5
# %bb.4:
.LBB1_35:
	leaq	-8(%rdi), %r8
	movq	(%r8), %r8
	movq	%r8, %rdx
	jmp	.LBB1_41
.Lfunc_end1:
                                        # -- End function



