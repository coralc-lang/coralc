	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
# %bb.0:
.LBB1_2:
	movl	$1, %edi
	addl	$2, %edi
	cmpl	$10, %edi
	jg	.LBB1_3
# %bb.2:
.LBB1_4:
	movl	$7, %eax
	retq
# %bb.1:
.LBB1_3:
	addl	$100, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



