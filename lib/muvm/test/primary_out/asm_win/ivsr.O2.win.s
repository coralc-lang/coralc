	.text
	.globl	strred                          # -- Begin function strred
	.p2align	4
	.def	strred; .scl 2; .type 32; .endef
strred:                                 # @strred
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	%rdi, %r9
# %bb.1:
.LBB1_5:
	cmpl	%esi, %r8d
	jl	.LBB1_6
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	retq
# %bb.2:
.LBB1_6:
	movl	(%r9), %eax
	addl	$1, %eax
	movl	%eax, (%r9)
	leal	1(%r8), %eax
	leaq	8(%r9), %rcx
	movl	%eax, %r8d
	movq	%rcx, %r9
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	shlcase                         # -- Begin function shlcase
	.p2align	4
	.def	shlcase; .scl 2; .type 32; .endef
shlcase:                                # @shlcase
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB26_29:
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	movq	%rdi, %r9
# %bb.1:
.LBB26_30:
	cmpq	%rsi, %r8
	jl	.LBB26_31
# %bb.3:
.LBB26_32:
	retq
# %bb.2:
.LBB26_31:
	movq	(%r9), %rdx
	leaq	(%rax,%rdx,1), %rcx
	leaq	2(%r8), %rax
	leaq	32(%r9), %rdx
	movq	%rax, %r8
	movq	%rcx, %rax
	movq	%rdx, %r9
	jmp	.LBB26_30
.Lfunc_end26:
                                        # -- End function



