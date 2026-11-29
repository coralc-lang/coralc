	.att_syntax
	.file "muvm"

	.text
	.globl	dup_test                        # -- Begin function dup_test
	.p2align	4
	.type	dup_test,@function
dup_test:                               # @dup_test
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
	cmpq	$5, %rsi
	jg	.LBB1_5
# %bb.2:
.LBB1_6:
	xorl	%eax, %eax
	subq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	leaq	(%rsi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	dup_test, .Lfunc_end1-dup_test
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
.LBB16_17:
	movq	$7, %rdi
	movq	$3, %rsi
	call	dup_test
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end16:
	.size	main, .Lfunc_end16-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

