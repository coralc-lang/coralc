	.text
	.globl	mul_pow2                        # -- Begin function mul_pow2
	.p2align	4
	.def	mul_pow2; .scl 2; .type 32; .endef
mul_pow2:                               # @mul_pow2
	movq	%rcx, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB1_4:
	movq	%rdi, %rsi
	shl	$4, %rsi
	shl	$1, %rdi
	shl	$3, %r8
	addq	%rsi, %rdi
	addq	%r8, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	udiv_1                          # -- Begin function udiv_1
	.p2align	4
	.def	udiv_1; .scl 2; .type 32; .endef
udiv_1:                                 # @udiv_1
	movq	%rcx, %rdi
# %bb.0:
.LBB14_16:
	shr	$2, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end14:
                                        # -- End function


	.text
	.globl	urem_1                          # -- Begin function urem_1
	.p2align	4
	.def	urem_1; .scl 2; .type 32; .endef
urem_1:                                 # @urem_1
# %bb.0:
.LBB22_24:
	xorl	%eax, %eax
	retq
.Lfunc_end22:
                                        # -- End function


	.text
	.globl	smin_same                       # -- Begin function smin_same
	.p2align	4
	.def	smin_same; .scl 2; .type 32; .endef
smin_same:                              # @smin_same
	movq	%rcx, %rdi
# %bb.0:
.LBB27_29:
	shl	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end27:
                                        # -- End function


	.text
	.globl	lex_chain                       # -- Begin function lex_chain
	.p2align	4
	.def	lex_chain; .scl 2; .type 32; .endef
lex_chain:                              # @lex_chain
	movq	%rcx, %rsi
	movq	%r8, %rdi
	movq	%rdx, %r8
# %bb.0:
.LBB34_38:
	addq	$4, %r8
	addq	%r8, %rsi
	addq	%rsi, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end34:
                                        # -- End function


	.text
	.globl	ext_chain                       # -- Begin function ext_chain
	.p2align	4
	.def	ext_chain; .scl 2; .type 32; .endef
ext_chain:                              # @ext_chain
	movl	%ecx, %edi
# %bb.0:
.LBB43_45:
	movslq	%edi, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end43:
                                        # -- End function



