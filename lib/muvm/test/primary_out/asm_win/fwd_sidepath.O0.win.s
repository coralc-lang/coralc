	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
	testl	%edi, %edi
	jne	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%edi, %edi
# %bb.3:
.LBB1_6:
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB1_4:
	movq	$9, %rdi
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



