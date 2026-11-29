	.text
	.globl	write                           # -- Begin function write
	.p2align	4
	.def	write; .scl 2; .type 32; .endef
write:                                  # @write
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	movq	%rsi, (%rdi)
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
# %bb.0:
.LBB7_8:
	subq	$32, %rsp
	leaq	-24(%rbp), %rcx
	movq	$5, %rdx
	call	write
	addq	$32, %rsp
	leaq	-24(%rbp), %r11
	movq	(%r11), %rdi
	movl	%edi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end7:
                                        # -- End function



