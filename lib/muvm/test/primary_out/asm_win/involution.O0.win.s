	.text
	.globl	xor2                            # -- Begin function xor2
	.p2align	4
	.def	xor2; .scl 2; .type 32; .endef
xor2:                                   # @xor2
	movq	%rcx, %rdi
# %bb.0:
.LBB1_4:
	xorq	$9, %rdi
	xorq	$9, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	addinv                          # -- Begin function addinv
	.p2align	4
	.def	addinv; .scl 2; .type 32; .endef
addinv:                                 # @addinv
	movq	%rcx, %rdi
# %bb.0:
.LBB9_11:
	addq	$100, %rdi
	addq	$-100, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end9:
                                        # -- End function



