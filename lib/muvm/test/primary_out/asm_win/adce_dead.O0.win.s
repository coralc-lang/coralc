	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %esi
	movl	%edx, %edi
# %bb.0:
.LBB1_4:
	addl	$1, %esi
	leal	(%rdi,%rdi,2), %esi
	addl	$4, %edi
	movl	$7, %eax
	retq
.Lfunc_end1:
                                        # -- End function



