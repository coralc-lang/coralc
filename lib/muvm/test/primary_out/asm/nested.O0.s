	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB1_2:
	xorl	%r8d, %r8d
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_3:
	cmpq	$4, %r9
	jl	.LBB1_4
# %bb.6:
.LBB1_8:
	movl	%r8d, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_4:
	xorl	%eax, %eax
	movq	%r8, %rdi
# %bb.3:
.LBB1_5:
	cmpq	$3, %rax
	jl	.LBB1_6
# %bb.5:
.LBB1_7:
	leaq	1(%r9), %rdx
	movq	%rax, %r8
	movq	%rdi, %r8
	movq	%rdx, %r9
	jmp	.LBB1_3
# %bb.4:
.LBB1_6:
	movq	%r9, %rcx
	imulq	%rax, %rcx
	leaq	(%rdi,%rcx,1), %rsi
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	movq	%rsi, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

