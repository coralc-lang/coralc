	.text
	.globl	inf                             # -- Begin function inf
	.p2align	4
	.def	inf; .scl 2; .type 32; .endef
inf:                                    # @inf
	pushq	%rbx
	movq	%rcx, %rbx
# %bb.0:
.LBB1_3:
	subq	$32, %rsp
	movq	%rbx, %rcx
	call	inf
	addq	$32, %rsp
	movq	%rax, %rdi
	addq	%rbx, %rdi
	movq	%rdi, %rax
	popq	%rbx
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB7_8:
	xorl	%eax, %eax
	retq
.Lfunc_end7:
                                        # -- End function



