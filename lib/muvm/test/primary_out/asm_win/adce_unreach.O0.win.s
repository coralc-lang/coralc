	.text
	.globl	g                               # -- Begin function g
	.p2align	4
	.def	g; .scl 2; .type 32; .endef
g:                                      # @g
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
# %bb.2:
.LBB1_5:
	movl	%edi, %eax
	retq
# %bb.1:
.LBB1_4:
	movl	$99, %eax
	retq
.Lfunc_end1:
                                        # -- End function



