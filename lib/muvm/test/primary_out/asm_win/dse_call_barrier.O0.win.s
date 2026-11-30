	.text
	.globl	touch                           # -- Begin function touch
	.p2align	4
	.def	touch; .scl 2; .type 32; .endef
touch:                                  # @touch
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	(%rdi), %rdi
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	subq	$24, %rsp
# %bb.0:
.LBB6_8:
	leaq	-24(%rbp), %rbx
	movq	$1, -24(%rbp)
	subq	$32, %rsp
	movq	%rbx, %rcx
	call	touch
	addq	$32, %rsp
	movq	$2, -24(%rbp)
	movq	-24(%rbp), %rdi
	movl	%edi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end6:
                                        # -- End function



