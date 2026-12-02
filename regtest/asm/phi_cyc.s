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
# %bb.0:
.LBB21_22:
	xorl	%esi, %esi
	movq	$3, %r8
	movq	$4, %rdi
# %bb.1:
.LBB21_39:
	cmpq	$10, %rsi
	jge	.LBB21_41
# %bb.2:
.LBB21_40:
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%rdi, %r10
	movq	%r8, %r11
	movq	%r10, %r8
	movq	%r11, %rdi
	jmp	.LBB21_39
# %bb.3:
.LBB21_41:
	leaq	(%r8,%rdi,1), %rsi
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	main, .Lfunc_end21-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

