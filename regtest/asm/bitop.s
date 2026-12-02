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
	movq	$64, %r14
	rep	bsfq %r14, %r14
	movl	%r8d, %r12d
	movl	$63, %r12d
	rep	bsrl %r12d, %r12d
	xorl	$31, %r12d
	movq	%rdi, %r13
	movq	%r13, %r11
	shrq	$32, %r11
	pushq	%r11
	movl	%r13d, %r11d
	shrl	$1, %r11d
	andl	$0x55555555, %r11d
	subl	%r11d, %r13d
	movl	%r13d, %r11d
	shrl	$2, %r11d
	andl	$0x33333333, %r11d
	andl	$0x33333333, %r13d
	addl	%r11d, %r13d
	movl	%r13d, %r11d
	shrl	$4, %r11d
	addl	%r11d, %r13d
	andl	$0x0F0F0F0F, %r13d
	imull	$0x01010101, %r13d, %r13d
	shrl	$24, %r13d
	popq	%r11
	pushq	%r13
	movl	%r11d, %r13d
	shrl	$1, %r13d
	andl	$0x55555555, %r13d
	subl	%r13d, %r11d
	movl	%r11d, %r13d
	shrl	$2, %r13d
	andl	$0x33333333, %r13d
	andl	$0x33333333, %r11d
	addl	%r13d, %r11d
	movl	%r11d, %r13d
	shrl	$4, %r13d
	addl	%r13d, %r11d
	andl	$0x0F0F0F0F, %r11d
	imull	$0x01010101, %r11d, %r11d
	shrl	$24, %r11d
	popq	%r13
	addl	%r11d, %r13d
	movl	%esi, %ecx
	movzbl	%cl, %ecx
	movl	$8, %ecx
	rep	bsfl %ecx, %ecx
	movl	%r9d, %edx
	movzwl	%dx, %edx
	movl	$63, %edx
	rep	bsrl %edx, %edx
	xorl	$31, %edx
	subl	$16, %edx
	movl	%r8d, %ebx
	movl	%ebx, %r11d
	shrl	$1, %r11d
	andl	$0x55555555, %r11d
	subl	%r11d, %ebx
	movl	%ebx, %r11d
	shrl	$2, %r11d
	andl	$0x33333333, %r11d
	andl	$0x33333333, %ebx
	addl	%r11d, %ebx
	movl	%ebx, %r11d
	shrl	$4, %r11d
	addl	%r11d, %ebx
	andl	$0x0F0F0F0F, %ebx
	imull	$0x01010101, %ebx, %ebx
	shrl	$24, %ebx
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

