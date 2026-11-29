	.att_syntax
	.file "muvm"

	.text
	.globl	run                             # -- Begin function run
	.p2align	4
	.type	run,@function
run:                                    # @run
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
# %bb.0:
.LBB1_3:
	leaq	-32(%rbp), %r11
	movq	$99, (%r11)
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_4:
	leaq	-32(%rbp), %r11
	movq	(%r11), %rax
	addq	$7, %rax
	imulq	$2, %rax
	addq	%rax, %r9
# %bb.2:
.LBB1_5:
	addq	$1, %r8
	cmpq	%rdi, %r8
	jl	.LBB1_4
# %bb.3:
.LBB1_6:
	movq	%r9, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	run, .Lfunc_end1-run
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

