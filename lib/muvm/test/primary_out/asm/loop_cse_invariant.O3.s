	.att_syntax
	.file "muvm"

	.text
	.globl	run                             # -- Begin function run
	.p2align	4
	.type	run,@function
run:                                    # @run
	.cfi_startproc
# %bb.0:
.LBB1_3:
	xorl	%r8d, %r8d
	xorl	%esi, %esi
# %bb.1:
.LBB1_4:
	addq	$212, %rsi
	addq	$1, %r8
	cmpq	%rdi, %r8
	jl	.LBB1_4
# %bb.2:
.LBB1_6:
	movq	%rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	run, .Lfunc_end1-run
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

