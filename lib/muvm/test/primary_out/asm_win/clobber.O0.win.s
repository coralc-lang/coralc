	.text
	.globl	clob                            # -- Begin function clob
	.p2align	4
	.def	clob; .scl 2; .type 32; .endef
clob:                                   # @clob
	pushq	%rbx
	pushq	%r12
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
	movq	$7, %rax
# %bb.1:
.LBB1_6:
	cmpq	%r8, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB1_7:
	imulq	$8, %r9, %rcx
	leaq	-1(%r9), %rdx
	imulq	$8, %rdx
	movq	%rdi, %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	%rdi, %r12
	movq	%rdx, %r11
	addq	%r11, %r12
	movq	(%r12), %rdx
	addq	$1, %rdx
	movq	%rdx, (%rbx)
	movq	%rsi, %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	(%rbx), %rcx
	addq	$3, %rcx
	movq	%rcx, (%rbx)
	leaq	(%rax,%rdx,1), %rcx
	leaq	1(%r9), %rax
	movq	%rax, %r9
	movq	%rcx, %rax
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



