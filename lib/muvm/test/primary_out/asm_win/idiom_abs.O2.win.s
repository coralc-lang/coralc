	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	subq	$10, %rdi
	movq	%rdi, %rsi
	movq	%rsi, %r11
	sarq	$63, %r11
	xorq	%r11, %rsi
	subq	%r11, %rsi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



