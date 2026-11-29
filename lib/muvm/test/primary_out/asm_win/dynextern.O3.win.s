	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB7_8:
	leaq	-16(%rbp), %rdi
	subq	$32, %rsp
	movq	$1, %rcx
	movq	%rdi, %rdx
	call	real_host_sym
	addq	$32, %rsp
	movq	%rax, %rsi
	subq	$32, %rsp
	call	engine_callback
	addq	$32, %rsp
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end7:
                                        # -- End function



