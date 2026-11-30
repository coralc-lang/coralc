	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rcx, %r8
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rdi
	leaq	-32(%rbp), %rsi
	testq	%r8, %r8
	je	.LBB1_4
# %bb.2:
.LBB1_5:
	movq	%rsi, %r8
# %bb.3:
.LBB1_6:
	movq	$1, (%r8)
	movq	$2, (%r8)
	movq	(%r8), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.1:
.LBB1_4:
	movq	%rdi, %r8
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



