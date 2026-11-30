	.text
	.globl	fwd                             # -- Begin function fwd
	.p2align	4
	.def	fwd; .scl 2; .type 32; .endef
fwd:                                    # @fwd
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	movl	$10, -16(%rbp)
	movl	$20, -12(%rbp)
	movl	-16(%rbp), %edi
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	dead                            # -- Begin function dead
	.p2align	4
	.def	dead; .scl 2; .type 32; .endef
dead:                                   # @dead
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB16_18:
	movl	$10, -16(%rbp)
	movl	-12(%rbp), %esi
	movl	$99, -16(%rbp)
	movq	%rsi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end16:
                                        # -- End function


	.text
	.globl	overlap                         # -- Begin function overlap
	.p2align	4
	.def	overlap; .scl 2; .type 32; .endef
overlap:                                # @overlap
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB29_31:
	movq	$1234605616436508552, %r10
	movq	%r10, -16(%rbp)
	movl	-16(%rbp), %edi
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end29:
                                        # -- End function



