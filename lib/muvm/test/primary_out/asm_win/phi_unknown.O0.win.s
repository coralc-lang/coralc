	.text
	.globl	mkptr                           # -- Begin function mkptr
	.p2align	4
	.def	mkptr; .scl 2; .type 32; .endef
mkptr:                                  # @mkptr
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_2:
	leaq	-16(%rbp), %rdi
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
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
	pushq	%r12
	subq	$16, %rsp
	movq	%rcx, %rbx
# %bb.0:
.LBB5_7:
	leaq	-32(%rbp), %r12
	subq	$32, %rsp
	call	mkptr
	addq	$32, %rsp
	movq	%rax, %rdi
	testq	%rbx, %rbx
	je	.LBB5_8
# %bb.2:
.LBB5_9:
	movq	%rdi, %rsi
# %bb.3:
.LBB5_10:
	movq	(%rsi), %rdi
	movl	%edi, %eax
	leaq	-16(%rbp), %rsp
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.1:
.LBB5_8:
	movq	%r12, %rsi
	jmp	.LBB5_10
.Lfunc_end5:
                                        # -- End function



