	.text
	.globl	strred                          # -- Begin function strred
	.p2align	4
	.def	strred; .scl 2; .type 32; .endef
strred:                                 # @strred
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpl	%esi, %r8d
	jl	.LBB1_6
# %bb.3:
.LBB1_7:
	xorl	%eax, %eax
	retq
# %bb.2:
.LBB1_6:
	imull	$8, %r8d, %eax
	movq	%rdi, %r9
	movq	%rax, %r11
	movslq	%r11d, %r11
	addq	%r11, %r9
	movl	(%r9), %eax
	addl	$1, %eax
	movl	%eax, (%r9)
	leal	1(%r8), %r9d
	movl	%r9d, %r8d
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	shlcase                         # -- Begin function shlcase
	.p2align	4
	.def	shlcase; .scl 2; .type 32; .endef
shlcase:                                # @shlcase
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB26_29:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB26_30:
	cmpq	%rsi, %r8
	jl	.LBB26_31
# %bb.3:
.LBB26_32:
	movq	%r9, %rax
	retq
# %bb.2:
.LBB26_31:
	movq	%r8, %rax
	shl	$4, %rax
	movq	%rdi, %rcx
	movq	%rax, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	2(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB26_30
.Lfunc_end26:
                                        # -- End function



