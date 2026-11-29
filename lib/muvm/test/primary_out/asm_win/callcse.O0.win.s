	.text
	.globl	pure                            # -- Begin function pure
	.p2align	4
	.def	pure; .scl 2; .type 32; .endef
pure:                                   # @pure
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	caller                          # -- Begin function caller
	.p2align	4
	.def	caller; .scl 2; .type 32; .endef
caller:                                 # @caller
	pushq	%rbx
	pushq	%r12
	subq	$8, %rsp
	movq	%rcx, %rbx
# %bb.0:
.LBB5_7:
	movq	(%rbx), %r12
	subq	$32, %rsp
	movq	$7, %rcx
	call	pure
	addq	$32, %rsp
	movq	%rax, %rdi
	movq	(%rbx), %rsi
	leaq	(%r12,%rsi,1), %r8
	leaq	(%r8,%rdi,1), %rax
	addq	$8, %rsp
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end5:
                                        # -- End function



