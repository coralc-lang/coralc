	.text
	.globl	countup                         # -- Begin function countup
	.p2align	4
	.def	countup; .scl 2; .type 32; .endef
countup:                                # @countup
# %bb.0:
.LBB1_2:
	xorl	%edi, %edi
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_3:
	leaq	42(%r8), %r9
	leaq	1(%rdi), %rsi
	cmpq	$10, %rdi
	jge	.LBB1_4
	movq	%rsi, %rdi
	movq	%r9, %r8
	jmp	.LBB1_3
# %bb.2:
.LBB1_4:
	movq	%r8, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	negstep                         # -- Begin function negstep
	.p2align	4
	.def	negstep; .scl 2; .type 32; .endef
negstep:                                # @negstep
# %bb.0:
.LBB20_22:
	movq	$10, %rdi
	xorl	%r8d, %r8d
# %bb.1:
.LBB20_23:
	leaq	7(%r8), %r9
	leaq	-1(%rdi), %rsi
	testq	%rdi, %rdi
	jle	.LBB20_24
	movq	%rsi, %rdi
	movq	%r9, %r8
	jmp	.LBB20_23
# %bb.2:
.LBB20_24:
	movq	%r8, %rax
	retq
.Lfunc_end20:
                                        # -- End function



