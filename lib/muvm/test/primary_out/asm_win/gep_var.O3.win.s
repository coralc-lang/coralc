	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	-64(%rbp), %rsi
	movq	%rsi, %r8
	movq	%rdi, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	$1, (%r8)
	movq	$2, -40(%rbp)
	movl	$2, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



