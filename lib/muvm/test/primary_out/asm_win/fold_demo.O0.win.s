	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %esi
	movl	%edx, %edi
# %bb.0:
.LBB1_4:
	imull	$1, %edi
	imull	$0, %esi
	movl	%edi, %r8d
	subl	%edi, %r8d
	addl	$5, %esi
	movl	%esi, %edi
	xorl	%esi, %edi
	movl	$9, %edi
	movl	%esi, %r11d
	movl	%esi, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



