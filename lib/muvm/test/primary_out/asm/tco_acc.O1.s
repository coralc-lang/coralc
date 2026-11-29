	.att_syntax
	.file "muvm"

	.text
	.globl	sumto                           # -- Begin function sumto
	.p2align	4
	.type	sumto,@function
sumto:                                  # @sumto
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
	movq	%rdi, %rbx
# %bb.0:
.LBB1_3:
	testq	%rbx, %rbx
	jle	.LBB1_4
# %bb.2:
.LBB1_5:
	leaq	-1(%rbx), %rdi
	call	sumto
	movq	%rax, %rsi
	leaq	(%rsi,%rbx,1), %rax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	xorl	%eax, %eax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sumto, .Lfunc_end1-sumto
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
.LBB15_16:
	movq	$5, %rdi
	call	sumto
	movq	%rax, %rdi
	movl	%edi, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

