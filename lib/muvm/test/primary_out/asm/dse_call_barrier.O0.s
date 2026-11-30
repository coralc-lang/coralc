	.att_syntax
	.file "muvm"

	.text
	.globl	touch                           # -- Begin function touch
	.p2align	4
	.type	touch,@function
touch:                                  # @touch
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	(%rdi), %rdi
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	touch, .Lfunc_end1-touch
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	subq	$24, %rsp
# %bb.0:
.LBB6_8:
	leaq	-24(%rbp), %rbx
	movq	$1, -24(%rbp)
	movq	%rbx, %rdi
	call	touch
	movq	$2, -24(%rbp)
	movq	-24(%rbp), %rdi
	movl	%edi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

