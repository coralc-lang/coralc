	.text
	.globl	leaf                            # -- Begin function leaf
	.p2align	4
	.def	leaf; .scl 2; .type 32; .endef
leaf:                                   # @leaf
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	wrap                            # -- Begin function wrap
	.p2align	4
	.def	wrap; .scl 2; .type 32; .endef
wrap:                                   # @wrap
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB7_9:
	leaq	-16(%rbp), %r11
	movq	%rdi, (%r11)
	leaq	-16(%rbp), %r11
	movq	(%r11), %rsi
	subq	$32, %rsp
	movq	%rsi, %rcx
	addq	$32, %rsp
	movq	%rbp, %rsp
	popq	%rbp
	jmp	leaf
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end7:
                                        # -- End function


	.text
	.globl	wflat                           # -- Begin function wflat
	.p2align	4
	.def	wflat; .scl 2; .type 32; .endef
wflat:                                  # @wflat
	subq	$8, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB17_19:
	subq	$32, %rsp
	movq	%rdi, %rcx
	addq	$32, %rsp
	addq	$8, %rsp
	jmp	leaf
	movq	%rsi, %rax
	addq	$8, %rsp
	retq
.Lfunc_end17:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbx
# %bb.0:
.LBB22_23:
	subq	$32, %rsp
	movq	$41, %rcx
	call	wrap
	addq	$32, %rsp
	movq	%rax, %rbx
	subq	$32, %rsp
	movq	$1, %rcx
	call	wflat
	addq	$32, %rsp
	movq	%rax, %rdi
	leaq	(%rbx,%rdi,1), %rsi
	movl	%esi, %eax
	popq	%rbx
	retq
.Lfunc_end22:
                                        # -- End function



