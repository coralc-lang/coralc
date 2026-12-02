	.att_syntax
	.file "muvm"

	.text
	.globl	bitops                          # -- Begin function bitops
	.p2align	4
	.type	bitops,@function
bitops:                                 # @bitops
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	pushq	%r14
	.cfi_offset %r14, -32
	.cfi_def_cfa_offset 40
	movl	%esi, %r8d
	movl	%edx, %esi
	movl	%ecx, %r9d
# %bb.0:
.LBB1_6:
	movq	%rdi, %r14
	tzcntq	%r14, %r14
	movl	%r8d, %r12d
	lzcntl	%r12d, %r12d
	movq	%rdi, %r13
	popcntq	%r13, %r13
	movl	%esi, %ecx
	movzbl	%cl, %ecx
	tzcntl	%ecx, %ecx
	movl	$8, %r11d
	cmpl	$32, %ecx
	cmove	%r11d, %ecx
	movl	%r9d, %edx
	movzwl	%dx, %edx
	lzcntl	%edx, %edx
	subl	$16, %edx
	movl	%r8d, %ebx
	popcntl	%ebx, %ebx
	movq	%rdi, %rax
	bswapq	%rax
	movl	%r8d, %r9d
	pushq	%rcx
	movl	%r8d, %ecx
	roll	%cl, %r9d
	popq	%rcx
	movq	%rdi, %rsi
	pushq	%rcx
	movq	%r8, %rcx
	rorq	%cl, %rsi
	popq	%rcx
	addq	%r12, %r14
	addq	%r14, %r13
	addq	%r13, %rcx
	addq	%rcx, %rdx
	addq	%rdx, %rbx
	addq	%rbx, %rax
	addq	%rax, %r9
	leaq	(%rsi,%r9,1), %rax
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	bitops, .Lfunc_end1-bitops
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

