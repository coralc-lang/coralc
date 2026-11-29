	.text
	.globl	affine                          # -- Begin function affine
	.p2align	4
	.def	affine; .scl 2; .type 32; .endef
affine:                                 # @affine
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	xorl	%esi, %esi
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	%rdi, %rsi
	jl	.LBB1_5
# %bb.3:
.LBB1_6:
	movq	%r8, %rax
	retq
# %bb.2:
.LBB1_5:
	imulq	$4, %rsi, %r9
	leaq	7(%r9), %rax
	leaq	(%r8,%rax,1), %r9
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB1_4
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	ivoff                           # -- Begin function ivoff
	.p2align	4
	.def	ivoff; .scl 2; .type 32; .endef
ivoff:                                  # @ivoff
	movq	%rcx, %rdi
# %bb.0:
.LBB22_24:
	movq	$10, %rsi
	xorl	%r8d, %r8d
# %bb.1:
.LBB22_25:
	cmpq	%rdi, %rsi
	jl	.LBB22_26
# %bb.3:
.LBB22_27:
	movq	%r8, %rax
	retq
# %bb.2:
.LBB22_26:
	leaq	3(%rsi), %rax
	leaq	(%r8,%rax,1), %r9
	leaq	2(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB22_25
.Lfunc_end22:
                                        # -- End function


	.text
	.globl	ptriv                           # -- Begin function ptriv
	.p2align	4
	.def	ptriv; .scl 2; .type 32; .endef
ptriv:                                  # @ptriv
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$64, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB41_43:
	leaq	-64(%rbp), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB41_44:
	cmpq	%rdi, %r8
	jl	.LBB41_45
# %bb.3:
.LBB41_46:
	movq	%r9, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
# %bb.2:
.LBB41_45:
	movq	%rsi, %rax
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	(%rax), %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB41_44
.Lfunc_end41:
                                        # -- End function


	.text
	.globl	ptrneg                          # -- Begin function ptrneg
	.p2align	4
	.def	ptrneg; .scl 2; .type 32; .endef
ptrneg:                                 # @ptrneg
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB59_63:
	xorl	%r9d, %r9d
	xorl	%eax, %eax
# %bb.1:
.LBB59_64:
	cmpq	%r8, %r9
	jl	.LBB59_65
# %bb.3:
.LBB59_66:
	retq
# %bb.2:
.LBB59_65:
	movq	%rdi, %rcx
	movq	%rsi, %r11
	addq	%r11, %rcx
	movq	(%rcx), %rdx
	leaq	(%rax,%rdx,1), %rcx
	leaq	1(%r9), %rax
	movq	%rax, %r9
	movq	%rcx, %rax
	jmp	.LBB59_64
.Lfunc_end59:
                                        # -- End function



