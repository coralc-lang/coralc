	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.def	f; .scl 2; .type 32; .endef
f:                                      # @f
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$152, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB1_2:
	leaq	-168(%rbp), %r8
	movups	(%r8), %xmm0
	movq	%xmm0, %rsi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rax
	leaq	-152(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rbx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r12
	leaq	-136(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r13
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rcx
	leaq	-120(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rdx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rdi
	movq	%rsi, %r15
	movq	$100, %r11
	cmpq	%r11, %r15
	cmovg	%r11, %r15
	leaq	-104(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r9
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rsi
	movq	%r15, %r14
	movq	%rax, %r11
	cmpq	%r11, %r14
	cmovg	%r11, %r14
	movq	%r14, %r15
	movq	%rbx, %r11
	cmpq	%r11, %r15
	cmovg	%r11, %r15
	leaq	-88(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rbx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rax
	movq	%r15, %r14
	movq	%r12, %r11
	cmpq	%r11, %r14
	cmovg	%r11, %r14
	movq	%r14, %r15
	movq	%r13, %r11
	cmpq	%r11, %r15
	cmovg	%r11, %r15
	leaq	-72(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %r13
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r12
	movq	%r15, %r14
	movq	%rcx, %r11
	cmpq	%r11, %r14
	cmovg	%r11, %r14
	movq	%r14, %r15
	movq	%rdx, %r11
	cmpq	%r11, %r15
	cmovg	%r11, %r15
	leaq	-56(%rbp), %r11
	movups	(%r11), %xmm0
	movq	%xmm0, %rcx
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %r8
	movq	%r15, %rdx
	movq	%rdi, %r11
	cmpq	%r11, %rdx
	cmovg	%r11, %rdx
	movq	%rdx, %rdi
	movq	%r9, %r11
	cmpq	%r11, %rdi
	cmovg	%r11, %rdi
	movq	%rdi, %r9
	movq	%rsi, %r11
	cmpq	%r11, %r9
	cmovg	%r11, %r9
	movq	%r9, %rdi
	movq	%rbx, %r11
	cmpq	%r11, %rdi
	cmovg	%r11, %rdi
	movq	%rdi, %rsi
	movq	%rax, %r11
	cmpq	%r11, %rsi
	cmovg	%r11, %rsi
	movq	%rsi, %rdi
	movq	%r13, %r11
	cmpq	%r11, %rdi
	cmovg	%r11, %rdi
	movq	%rdi, %rsi
	movq	%r12, %r11
	cmpq	%r11, %rsi
	cmovg	%r11, %rsi
	movq	%rsi, %rdi
	movq	%rcx, %r11
	cmpq	%r11, %rdi
	cmovg	%r11, %rdi
	movq	%rdi, %rsi
	movq	%r8, %r11
	cmpq	%r11, %rsi
	cmovg	%r11, %rsi
	movq	%rsi, %rax
	movdqa	0(%rsp), %xmm15
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



