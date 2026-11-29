	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB1_2:
	xorl	%edi, %edi
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$10, %rdi
	jl	.LBB1_4
# %bb.3:
.LBB1_5:
	movl	%esi, %eax
	retq
# %bb.2:
.LBB1_4:
	leaq	(%rsi,%rdi,1), %r8
	leaq	1(%rdi), %rsi
	movq	%rsi, %rdi
	movq	%r8, %rsi
	jmp	.LBB1_3
.Lfunc_end1:
                                        # -- End function



