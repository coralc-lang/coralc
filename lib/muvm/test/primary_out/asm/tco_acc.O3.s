	.att_syntax
	.file "muvm"

	.text
	.globl	sumto                           # -- Begin function sumto
	.p2align	4
	.type	sumto,@function
sumto:                                  # @sumto
	.cfi_startproc
# %bb.0:
.LBB1_3:
	xorl	%esi, %esi
	movq	%rdi, %r8
# %bb.1:
.LBB1_24:
	testq	%r8, %r8
	jle	.LBB1_28
# %bb.3:
.LBB1_29:
	leaq	-1(%r8), %rax
	leaq	(%rsi,%r8,1), %r9
	movq	%r9, %rsi
	movq	%rax, %r8
	jmp	.LBB1_24
# %bb.2:
.LBB1_28:
	movq	%rsi, %rax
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
# %bb.0:
.LBB15_16:
	xorl	%edi, %edi
	movq	$5, %rsi
# %bb.1:
.LBB15_45:
	testq	%rsi, %rsi
	jle	.LBB15_46
# %bb.3:
.LBB15_47:
	leaq	-1(%rsi), %r9
	leaq	(%rdi,%rsi,1), %r8
	movq	%r8, %rdi
	movq	%r9, %rsi
	jmp	.LBB15_45
# %bb.2:
.LBB15_46:
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

