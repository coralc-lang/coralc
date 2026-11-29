	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
# %bb.0:
.LBB1_3:
	testl	%edi, %edi
	jne	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%eax, %eax
# %bb.3:
.LBB1_6:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	movq	$9, %rax
	jmp	.LBB1_6
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

