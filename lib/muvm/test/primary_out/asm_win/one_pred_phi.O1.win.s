	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
	addl	$1, %edi
	addl	$1, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



