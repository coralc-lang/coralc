	.text
	.globl	diamond                         # -- Begin function diamond
	.p2align	4
	.def	diamond; .scl 2; .type 32; .endef
diamond:                                # @diamond
	movq	%rcx, %rax
	movq	%rdx, %r9
	movq	%r8, %rdi
# %bb.0:
.LBB1_5:
	testq	%rax, %rax
	jg	.LBB1_6
# %bb.2:
.LBB1_7:
	leaq	(%rax,%r9,1), %r8
	imulq	%rdi, %r8
	movq	%r8, %rdi
# %bb.3:
.LBB1_8:
	movq	%rdi, %rax
	retq
# %bb.1:
.LBB1_6:
	leaq	(%rax,%r9,1), %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rdi
	jmp	.LBB1_8
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	shared_prefix                   # -- Begin function shared_prefix
	.p2align	4
	.def	shared_prefix; .scl 2; .type 32; .endef
shared_prefix:                          # @shared_prefix
	movq	%rcx, %r9
	movl	%r8d, %eax
	movq	%rdx, %r8
# %bb.0:
.LBB20_24:
	testl	%eax, %eax
	jne	.LBB20_25
# %bb.2:
.LBB20_26:
	movq	%r9, %rsi
	subq	%r8, %rsi
	addq	$16, %rsi
	movq	%rsi, %rax
# %bb.3:
.LBB20_27:
	retq
# %bb.1:
.LBB20_25:
	movq	%r9, %rdi
	subq	%r8, %rdi
	addq	$8, %rdi
	movq	%rdi, %rax
	jmp	.LBB20_27
.Lfunc_end20:
                                        # -- End function



