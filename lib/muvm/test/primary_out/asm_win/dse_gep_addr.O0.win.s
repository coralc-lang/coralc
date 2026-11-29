	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
# %bb.0:
.LBB1_3:
	leaq	-24(%rbp), %rsi
	leaq	-32(%rbp), %r11
	movq	$1, (%r11)
	movq	$2, (%rsi)
	movq	(%rsi), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



