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
	xorl	%edi, %edi
	xorl	%esi, %esi
# %bb.1:
.LBB1_3:
	cmpq	$4, %rsi
	jge	.LBB1_8
	xorl	%eax, %eax
	movq	%rdi, %r8
	jmp	.LBB1_5
# %bb.5:
.LBB1_8:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	cmpq	$3, %rax
	jl	.LBB1_6
# %bb.4:
.LBB1_7:
	leaq	1(%rsi), %rax
	movq	%r8, %rdi
	movq	%rax, %rsi
	jmp	.LBB1_3
# %bb.3:
.LBB1_6:
	movq	%rsi, %rcx
	imulq	%rax, %rcx
	leaq	(%r8,%rcx,1), %r9
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	movq	%r9, %r8
	jmp	.LBB1_5
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

