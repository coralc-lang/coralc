	.att_syntax
	.file "muvm"

	.text
	.globl	nest                            # -- Begin function nest
	.p2align	4
	.type	nest,@function
nest:                                   # @nest
	.cfi_startproc
# %bb.0:
.LBB1_3:
	cmpq	$7, %rdi
	sete	%dil
	movzbl	%dil, %edi
	xorl	%eax, %eax
# %bb.2:
.LBB1_66:
	addq	$1, %rax
	cmpq	$4, %rax
	jge	.Lphi1_98_f
	jmp	.LBB1_66
.Lphi1_98_f:
	xorl	%r8d, %r8d
# %bb.3:
.LBB1_72:
	addq	$1, %r8
	cmpq	$4, %r8
	jge	.Lphi1_117_f
	jmp	.LBB1_72
.Lphi1_117_f:
	xorl	%r8d, %r8d
	xorl	%eax, %eax
# %bb.4:
.LBB1_78:
	leaq	1(%rax), %r9
	leaq	2(%rax), %rcx
	movq	%rcx, %rsi
	movq	%r9, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rsi
	leaq	1(%r8), %r9
	cmpq	$4, %r9
	jge	.LBB1_13
	movq	%r9, %r8
	movq	%rsi, %rax
	jmp	.LBB1_78
# %bb.1:
.LBB1_13:
	imulq	$10, %r8
	addq	$3, %r8
	leaq	(%r8,%rax,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	nest, .Lfunc_end1-nest
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB48_49:
	xorl	%r8d, %r8d
# %bb.2:
.LBB48_175:
	addq	$1, %r8
	cmpq	$4, %r8
	jge	.Lphi48_188_f
	jmp	.LBB48_175
.Lphi48_188_f:
	xorl	%edi, %edi
# %bb.3:
.LBB48_176:
	addq	$1, %rdi
	cmpq	$4, %rdi
	jge	.Lphi48_192_f
	jmp	.LBB48_176
.Lphi48_192_f:
	xorl	%edi, %edi
	xorl	%r8d, %r8d
# %bb.4:
.LBB48_177:
	leaq	1(%r8), %r9
	leaq	1(%rdi), %rsi
	cmpq	$4, %rsi
	jge	.LBB48_174
	movq	%rsi, %rdi
	movq	%r9, %r8
	jmp	.LBB48_177
# %bb.1:
.LBB48_174:
	imulq	$10, %rdi
	addq	$3, %rdi
	addq	%r8, %rdi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end48:
	.size	main, .Lfunc_end48-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

