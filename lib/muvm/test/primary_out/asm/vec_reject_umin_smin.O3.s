	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$136, %rsp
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
	movq	%rdi, %rax
	movq	%r8, %r11
	cmpq	%r11, %rax
	cmovg	%r11, %rax
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

