	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_2:
	leaq	-16(%rbp), %r11
	movq	$1, (%r11)
	leaq	-16(%rbp), %r11
	movq	(%r11), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



