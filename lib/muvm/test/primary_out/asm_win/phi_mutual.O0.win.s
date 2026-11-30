	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %rsi
	testq	%rdi, %rdi
	je	.LBB1_4
# %bb.2:
.LBB1_5:
	movq	%rsi, %r8
	movq	%rsi, %r9
# %bb.3:
.LBB1_6:
	leaq	1(%rdi), %rcx
	cmpq	$10, %rdi
	jl	.LBB1_6
# %bb.4:
.LBB1_7:
	movq	(%r8), %rdi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.1:
.LBB1_4:
	movq	%r9, %r10
	movq	%r8, %r11
	movq	%r10, %r8
	movq	%r11, %r9
	jmp	.LBB1_6
.Lfunc_end1:
                                        # -- End function



