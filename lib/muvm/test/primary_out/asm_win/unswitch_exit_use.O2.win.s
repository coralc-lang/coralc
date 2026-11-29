	.text
	.globl	acc                             # -- Begin function acc
	.p2align	4
	.def	acc; .scl 2; .type 32; .endef
acc:                                    # @acc
	movl	%ecx, %esi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	xorl	%r9d, %r9d
	xorl	%edi, %edi
# %bb.1:
.LBB1_5:
	cmpq	%r8, %r9
	jge	.Lphi1_16_f
	jmp	.LBB1_6
.Lphi1_16_f:
	movq	%rdi, %rsi
# %bb.3:
.LBB1_10:
	addq	$7, %rsi
	movq	%rsi, %rax
	retq
# %bb.2:
.LBB1_6:
	leaq	1(%r9), %rax
	testl	%esi, %esi
	je	.Lphi1_17_f
	movq	%rax, %r10
	movq	%r9, %r11
	movq	%r10, %r9
	movq	%r11, %rdi
	jmp	.LBB1_5
.Lphi1_17_f:
	movq	%rdi, %rsi
	jmp	.LBB1_10
.Lfunc_end1:
                                        # -- End function



