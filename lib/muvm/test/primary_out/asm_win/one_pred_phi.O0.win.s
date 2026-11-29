	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
# %bb.1:
.LBB1_4:
	addl	$1, %edi
	movl	%edi, %esi
# %bb.2:
.LBB1_5:
	addl	$1, %esi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



