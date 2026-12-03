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
.LBB2_3:
	leaq	.Lcs5(%rip), %r11
	movq	%r11, %rdi
	movb	$0, %al
	call	printf@PLT
	movl	%eax, %esi
	addq	$8, %rspz
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        # -- End function


	.section	.rodata
.Lcs5:
	.asciz "1231324131434"


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits
