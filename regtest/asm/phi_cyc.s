	.att_syntax
	.file "muvm"

	.text
	.globl	swap                            # -- Begin function swap
	.p2align	4
	.type	swap,@function
swap:                                   # @swap
	.cfi_startproc
	movq	%rdi, %r8
	movq	%rsi, %rdi
	movq	%rdx, %r9
# %bb.0:
.LBB1_5:
	xorl	%eax, %eax
	movq	%r8, %rcx
	movq	%rdi, %rsi
0, %rsp
# %bb.1:
.LBB1_6:
	cmpq	%r9, %rax
	jge	.LBB1_8
# %bb.2:
.LBB1_7:
	leaq	1(%rax), %rcx
	movq	%rcx, %rax
	movq	%rsi, %r10
	movq	%rcx, %r11
	movq	%r10, %rcx
	movq	%r11, %rsi
0, %rsp
	jmp	.LBB1_6
# %bb.3:
.LBB1_8:
	leaq	(%rcx,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB21_22:
	movq	$3, %rdi
	movq	$4, %rsi
	movq	$10, %rdx
	call	swap
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	main, .Lfunc_end21-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

