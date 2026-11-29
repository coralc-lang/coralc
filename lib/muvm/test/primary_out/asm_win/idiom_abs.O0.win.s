	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	subq	$10, %rdi
	testq	%rdi, %rdi
	setl	%sil
	movzbl	%sil, %esi
	movq	%rdi, %r8
	negq	%r8
	movq	%rdi, %r9
	movq	%r8, %r11
	testq	%rsi, %rsi
	cmovne	%r11, %r9
	movl	%r9d, %eax
	retq
.Lfunc_end1:
                                        # -- End function



