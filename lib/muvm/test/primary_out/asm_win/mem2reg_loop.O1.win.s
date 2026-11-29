	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
	xorl	%esi, %esi
# %bb.1:
.LBB1_4:
	cmpl	%edi, %esi
	jl	.LBB1_5
# %bb.3:
.LBB1_6:
	movl	%esi, %eax
	retq
# %bb.2:
.LBB1_5:
	leal	1(%rsi), %r8d
	movl	%r8d, %esi
	jmp	.LBB1_4
.Lfunc_end1:
                                        # -- End function



