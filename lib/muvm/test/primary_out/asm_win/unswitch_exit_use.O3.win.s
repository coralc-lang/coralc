	.text
	.globl	acc                             # -- Begin function acc
	.p2align	4
	.def	acc; .scl 2; .type 32; .endef
acc:                                    # @acc
	movl	%ecx, %r8d
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	testl	%r8d, %r8d
	je	.Lphi1_41_f
	xorl	%r8d, %r8d
	xorl	%edi, %edi
	jmp	.LBB1_5
.Lphi1_41_f:
	xorl	%esi, %esi
# %bb.3:
.LBB1_10:
	addq	$7, %rsi
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jge	.Lphi1_16_f
	jmp	.LBB1_6
.Lphi1_16_f:
	movq	%rdi, %rsi
	jmp	.LBB1_10
# %bb.2:
.LBB1_6:
	leaq	1(%r8), %r9
	movq	%r9, %r10
	movq	%r8, %r11
	movq	%r10, %r8
	movq	%r11, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



