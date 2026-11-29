	.text
	.globl	nest                            # -- Begin function nest
	.p2align	4
	.def	nest; .scl 2; .type 32; .endef
nest:                                   # @nest
	pushq	%rbx
	pushq	%r12
	movq	%rcx, %rsi
# %bb.0:
.LBB1_3:
	xorl	%edi, %edi
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	$3, %rdi
	jl	.LBB1_5
# %bb.10:
.LBB1_13:
	imulq	$10, %rcx
	addq	%rdi, %rcx
	leaq	(%rcx,%r8,1), %rax
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB1_5:
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_6:
# %bb.4:
.LBB1_7:
	cmpq	$7, %rsi
	je	.LBB1_8
# %bb.6:
.LBB1_9:
	leaq	2(%r8), %rax
	movq	%rax, %rbx
# %bb.7:
.LBB1_10:
# %bb.8:
.LBB1_11:
	leaq	1(%rcx), %rdx
	cmpq	$4, %rdx
	jge	.LBB1_12
	movq	%rdx, %rcx
	movq	%rbx, %r8
	jmp	.LBB1_6
# %bb.5:
.LBB1_8:
	leaq	1(%r8), %r9
	movq	%r9, %rbx
	jmp	.LBB1_10
# %bb.9:
.LBB1_12:
	leaq	1(%rdi), %r12
	movq	%r12, %rdi
	jmp	.LBB1_4
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$8, %rsp
# %bb.0:
.LBB48_49:
	subq	$32, %rsp
	movq	$7, %rcx
	call	nest
	addq	$32, %rsp
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	retq
.Lfunc_end48:
                                        # -- End function



