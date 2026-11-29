	.text
	.globl	run                             # -- Begin function run
	.p2align	4
	.def	run; .scl 2; .type 32; .endef
run:                                    # @run
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	xorl	%r8d, %r8d
	xorl	%esi, %esi
# %bb.1:
.LBB1_4:
	addq	$212, %rsi
	addq	$1, %r8
	cmpq	%rdi, %r8
	jl	.LBB1_4
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function



