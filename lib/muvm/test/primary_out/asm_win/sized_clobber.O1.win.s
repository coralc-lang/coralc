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
	leaq	-16(%rbp), %r11
	movl	$10, (%r11)
	leaq	-12(%rbp), %rsi
	movl	$20, (%rsi)
	leaq	-16(%rbp), %r11
	movl	(%r11), %edi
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
	leaq	-16(%rbp), %r11
	movl	$10, (%r11)
	leaq	-12(%rbp), %rsi
	movl	(%rsi), %esi
	leaq	-16(%rbp), %r11
	movl	$99, (%r11)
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
	leaq	-16(%rbp), %r11
	movq	$1234605616436508552, %r10
	movq	%r10, (%r11)
	leaq	-16(%rbp), %r11
	movl	(%r11), %edi
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end29:
                                        # -- End function



