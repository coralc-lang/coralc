	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB4_5:
	leaq	fmt(%rip), %rdi
	movq	$42, %rsi
	movq	$7, %rdx
	movb	$0, %al
	call	printf@PLT
	movl	%eax, %edi
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cfi_endproc
                                        # -- End function


	.section	.rodata
fmt:
	.asciz "got %d and %d\n"


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

