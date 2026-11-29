	.text
	.globl	side                            # -- Begin function side
	.p2align	4
	.def	side; .scl 2; .type 32; .endef
side:                                   # @side
# %bb.0:
.LBB1_2:
	movq	$1, %rax
	retq
.Lfunc_end1:
                                        # -- End function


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
	subq	$264, %rsp
# %bb.0:
.LBB5_6:
	leaq	-152(%rbp), %rdi
	leaq	-280(%rbp), %rbx
	xorl	%r12d, %r12d
# %bb.1:
.LBB5_7:
	cmpq	$16, %r12
	jl	.LBB5_8
# %bb.4:
.LBB5_10:
	xorl	%eax, %eax
	leaq	-24(%rbp), %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB5_8:
	movq	%rdi, %rsi
	movq	%r12, %r11
	imulq	$8, %r11
	addq	%r11, %rsi
	movq	(%rsi), %r13
	subq	$32, %rsp
	call	side
	addq	$32, %rsp
	movq	%rax, %r8
	leaq	(%r13,%r8,1), %rsi
	movq	%rbx, %r8
	movq	%r12, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	%rsi, (%r8)
# %bb.3:
.LBB5_9:
	leaq	1(%r12), %rsi
	movq	%rsi, %r12
	jmp	.LBB5_7
.Lfunc_end5:
                                        # -- End function



