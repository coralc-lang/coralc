	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbx
	pushq	%r12
	subq	$24, %rsp
	movdqa	%xmm15, 0(%rsp)
	movq	%rcx, %rdi
	movq	%rdx, %rax
# %bb.0:
.LBB1_4:
	movups	(%rax), %xmm0
	movq	%xmm0, %rsi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r8
	leaq	16(%rax), %rax
	xorl	%ecx, %ecx
	movq	%r8, %rdx
	movq	%rsi, %r9
	movq	%rax, %rdx
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %rcx
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	movdqa	0(%rsp), %xmm15
	addq	$24, %rsp
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB1_6:
	movq	%r9, (%rdx)
	leaq	1(%rcx), %r12
	leaq	8(%rdx), %rbx
	movq	%r12, %rcx
	movq	%r9, %r10
	movq	%rdx, %r11
	movq	%r10, %rdx
	movq	%r11, %r9
	movq	%rbx, %rdx
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function



