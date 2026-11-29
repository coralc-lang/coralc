	.att_syntax
	.file "muvm"

	.text
	.globl	eqchain                         # -- Begin function eqchain
	.p2align	4
	.type	eqchain,@function
eqchain:                                # @eqchain
	.cfi_startproc
# %bb.0:
.LBB1_3:
	cmpq	$1, %rdi
	je	.LBB1_6
# %bb.1:
.LBB1_4:
	cmpq	$2, %rdi
	je	.LBB1_7
# %bb.2:
.LBB1_5:
	cmpq	$3, %rdi
	je	.LBB1_8
# %bb.6:
.LBB1_9:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB1_6:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.4:
.LBB1_7:
	movq	$22, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.5:
.LBB1_8:
	movq	$33, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	eqchain, .Lfunc_end1-eqchain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	nechain                         # -- Begin function nechain
	.p2align	4
	.type	nechain,@function
nechain:                                # @nechain
	.cfi_startproc
# %bb.0:
.LBB27_29:
	cmpq	$1, %rdi
	jne	.LBB27_30
# %bb.3:
.LBB27_32:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB27_30:
	cmpq	$2, %rdi
	jne	.LBB27_31
# %bb.4:
.LBB27_33:
	movq	$22, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB27_31:
	cmpq	$3, %rdi
	jne	.LBB27_35
# %bb.5:
.LBB27_34:
	movq	$33, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.6:
.LBB27_35:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end27:
	.size	nechain, .Lfunc_end27-nechain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mixed                           # -- Begin function mixed
	.p2align	4
	.type	mixed,@function
mixed:                                  # @mixed
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB46_49:
	cmpq	$1, %rsi
	je	.LBB46_51
# %bb.1:
.LBB46_50:
	cmpq	$2, %rdi
	je	.LBB46_52
# %bb.4:
.LBB46_53:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB46_51:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB46_52:
	movq	$22, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end46:
	.size	mixed, .Lfunc_end46-mixed
	.cfi_endproc
                                        # -- End function


	.text
	.globl	phicase                         # -- Begin function phicase
	.p2align	4
	.type	phicase,@function
phicase:                                # @phicase
	.cfi_startproc
# %bb.0:
.LBB61_64:
	testl	%esi, %esi
	je	.Lphi61_71_f
	jmp	.LBB61_65
.Lphi61_71_f:
	movq	$9, %rax
# %bb.5:
.LBB61_70:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB61_65:
	cmpq	$1, %rdi
	je	.LBB61_67
# %bb.2:
.LBB61_66:
	cmpq	$2, %rdi
	jne	.LBB61_69
	movq	$7, %rax
	jmp	.LBB61_70
# %bb.4:
.LBB61_69:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB61_67:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end61:
	.size	phicase, .Lfunc_end61-phicase
	.cfi_endproc
                                        # -- End function


	.text
	.globl	rangechain                      # -- Begin function rangechain
	.p2align	4
	.type	rangechain,@function
rangechain:                             # @rangechain
	.cfi_startproc
# %bb.0:
.LBB83_85:
	cmpq	$4, %rdi
	jb	.LBB83_87
# %bb.1:
.LBB83_86:
	cmpq	$8, %rdi
	jb	.LBB83_88
# %bb.4:
.LBB83_89:
	movq	$3, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB83_87:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB83_88:
	movq	$2, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end83:
	.size	rangechain, .Lfunc_end83-rangechain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	range_unsorted                  # -- Begin function range_unsorted
	.p2align	4
	.type	range_unsorted,@function
range_unsorted:                         # @range_unsorted
	.cfi_startproc
# %bb.0:
.LBB99_101:
	cmpq	$4, %rdi
	jb	.LBB99_103
# %bb.1:
.LBB99_102:
	cmpq	$2, %rdi
	jb	.LBB99_104
# %bb.4:
.LBB99_105:
	movq	$3, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB99_103:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB99_104:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end99:
	.size	range_unsorted, .Lfunc_end99-range_unsorted
	.cfi_endproc
                                        # -- End function


	.text
	.globl	range_wide                      # -- Begin function range_wide
	.p2align	4
	.type	range_wide,@function
range_wide:                             # @range_wide
	.cfi_startproc
# %bb.0:
.LBB113_115:
	cmpq	$40, %rdi
	jb	.LBB113_117
# %bb.1:
.LBB113_116:
	cmpq	$100, %rdi
	jb	.LBB113_118
# %bb.4:
.LBB113_119:
	movq	$3, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB113_117:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB113_118:
	movq	$2, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end113:
	.size	range_wide, .Lfunc_end113-range_wide
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

