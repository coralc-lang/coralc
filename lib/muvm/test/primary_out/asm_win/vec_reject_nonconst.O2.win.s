	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	subq	$256, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	xorl	%r9d, %r9d
	leaq	-144(%rbp), %rax
	leaq	-272(%rbp), %rcx
# %bb.1:
.LBB1_4:
	cmpq	%rdi, %r9
	jl	.LBB1_5
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	leaq	-16(%rbp), %rsp
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB1_5:
	movq	(%rax), %rdx
	movq	%rdx, (%rcx)
	leaq	1(%r9), %rdx
	leaq	8(%rax), %rbx
	leaq	8(%rcx), %r12
	movq	%rdx, %r9
	movq	%rbx, %rax
	movq	%r12, %rcx
	jmp	.LBB1_4
.Lfunc_end1:
                                        # -- End function



