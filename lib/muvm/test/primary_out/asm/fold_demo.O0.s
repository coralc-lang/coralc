	.att_syntax
	.file "muvm"

	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	movq	%rdi, %r10
	movl	%esi, %edi
	movl	%r10d, %esi
# %bb.0:
.LBB1_4:
	imull	$1, %edi
	imull	$0, %esi
	movl	%edi, %r8d
	subl	%edi, %r8d
	addl	$5, %esi
	movl	%esi, %edi
	xorl	%esi, %edi
	movl	$9, %eax
	movl	%esi, %r11d
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

