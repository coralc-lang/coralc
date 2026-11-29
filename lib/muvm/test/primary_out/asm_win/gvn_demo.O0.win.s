	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
# %bb.0:
.LBB1_2:
	movl	$1, %esi
	addl	$2, %esi
	movl	$2, %edi
	addl	$1, %edi
	addl	%edi, %esi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



