	.att_syntax
	.file "muvm"

	.text
	.globl	affine                          # -- Begin function affine
	.p2align	4
	.type	affine,@function
affine:                                 # @affine
	.cfi_startproc
# %bb.0:
.LBB1_3:
	xorl	%esi, %esi
	xorl	%r9d, %r9d
	movq	$7, %r8
# %bb.1:
.LBB1_4:
	cmpq	%rdi, %rsi
	jl	.LBB1_5
# %bb.3:
.LBB1_6:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	leaq	(%r9,%r8,1), %rax
	leaq	1(%rsi), %r9
	leaq	4(%r8), %rcx
	movq	%r9, %rsi
	movq	%rax, %r9
	movq	%rcx, %r8
	jmp	.LBB1_4
.Lfunc_end1:
	.size	affine, .Lfunc_end1-affine
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ivoff                           # -- Begin function ivoff
	.p2align	4
	.type	ivoff,@function
ivoff:                                  # @ivoff
	.cfi_startproc
# %bb.0:
.LBB22_24:
	movq	$10, %rsi
	xorl	%r9d, %r9d
	movq	$13, %r8
# %bb.1:
.LBB22_25:
	cmpq	%rdi, %rsi
	jl	.LBB22_26
# %bb.3:
.LBB22_27:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB22_26:
	leaq	(%r9,%r8,1), %rax
	leaq	2(%rsi), %r9
	leaq	2(%r8), %rcx
	movq	%r9, %rsi
	movq	%rax, %r9
	movq	%rcx, %r8
	jmp	.LBB22_25
.Lfunc_end22:
	.size	ivoff, .Lfunc_end22-ivoff
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ptriv                           # -- Begin function ptriv
	.p2align	4
	.type	ptriv,@function
ptriv:                                  # @ptriv
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$64, %rsp
# %bb.0:
.LBB41_43:
	leaq	-64(%rbp), %rsi
	xorl	%r8d, %r8d
	xorl	%eax, %eax
	movq	%rsi, %r9
# %bb.1:
.LBB41_44:
	cmpq	%rdi, %r8
	jl	.LBB41_45
# %bb.3:
.LBB41_46:
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB41_45:
	movq	(%r9), %rdx
	leaq	(%rax,%rdx,1), %rcx
	leaq	1(%r8), %rax
	leaq	8(%r9), %rdx
	movq	%rax, %r8
	movq	%rcx, %rax
	movq	%rdx, %r9
	jmp	.LBB41_44
.Lfunc_end41:
	.size	ptriv, .Lfunc_end41-ptriv
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ptrneg                          # -- Begin function ptrneg
	.p2align	4
	.type	ptrneg,@function
ptrneg:                                 # @ptrneg
	.cfi_startproc
	movq	%rsi, %rax
	movq	%rdi, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB59_63:
	movq	%rax, %r11
	addq	%r11, %rsi
	xorl	%eax, %eax
	xorl	%r8d, %r8d
# %bb.1:
.LBB59_64:
	cmpq	%rdi, %rax
	jl	.LBB59_65
# %bb.3:
.LBB59_66:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB59_65:
	movq	(%rsi), %rcx
	leaq	(%r8,%rcx,1), %r9
	leaq	1(%rax), %r8
	movq	%r8, %rax
	movq	%r9, %r8
	jmp	.LBB59_64
.Lfunc_end59:
	.size	ptrneg, .Lfunc_end59-ptrneg
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

