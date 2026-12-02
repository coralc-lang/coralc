	.att_syntax
	.file "muvm"

	.text
	.globl	d                               # -- Begin function d
	.p2align	4
	.type	d,@function
d:                                      # @d
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	.cfi_def_cfa_offset 32
	movl	%esi, %r12d
	movq	%rcx, %r9
	movq	%rdi, %rsi
# %bb.0:
.LBB1_7:
	movq	%rsi, %rdi
	sar	$63, %rdi
	movq	%rdi, %rax
	andq	$7, %rax
	leaq	(%rsi,%rax,1), %rdi
	movq	%rdi, %rsi
	sar	$3, %rsi
	andq	$7, %rdi
	subq	%rax, %rdi
	movq	%r9, %rax
	shr	$4, %rax
	andq	$15, %r9
	movl	%r12d, %ecx
	sar	$31, %ecx
	movl	%ecx, %ebx
	andl	$3, %ebx
	leal	(%r12,%rbx,1), %ecx
	sar	$2, %ecx
	movl	%r12d, %ebx
	sar	$31, %ebx
	movl	%ebx, %r13d
	andl	$3, %r13d
	leal	(%r12,%r13,1), %ebx
	andl	$3, %ebx
	subl	%r13d, %ebx
	shr	$5, %r12d
	movl	%edx, %r13d
	sar	$7, %r13b
	andl	$1, %r13d
	addl	%r13d, %edx
	sar	$1, %dl
	movl	%r8d, %r13d
	sar	$15, %r13w
	andl	$7, %r13d
	addl	%r13d, %r8d
	andl	$7, %r8d
	subl	%r13d, %r8d
	addq	%rsi, %rax
	addq	%rdi, %rax
	addq	%r9, %rax
	addq	%rcx, %rax
	addq	%rbx, %rax
	addq	%r12, %rax
	addq	%rdx, %rax
	addq	%r8, %rax
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	d, .Lfunc_end1-d
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

