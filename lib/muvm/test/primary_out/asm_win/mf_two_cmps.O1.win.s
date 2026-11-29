	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	3(%rdi), %r8
	cmpq	$10, %rdi
	jl	.LBB1_4
# %bb.2:
.LBB1_5:
	cmpq	$100, %r8
	jg	.LBB1_6
# %bb.4:
.LBB1_7:
	movl	$3, %eax
	retq
# %bb.1:
.LBB1_4:
	movl	$1, %eax
	retq
# %bb.3:
.LBB1_6:
	movl	$2, %eax
	retq
.Lfunc_end1:
                                        # -- End function



