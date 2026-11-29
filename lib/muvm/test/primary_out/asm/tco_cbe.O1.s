	.att_syntax
	.file "muvm"

	.text
	.globl	inf                             # -- Begin function inf
	.p2align	4
	.type	inf,@function
inf:                                    # @inf
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
	movq	%rdi, %rbx
# %bb.0:
.LBB1_3:
	movq	%rbx, %rdi
	call	inf
	movq	%rax, %rdi
	leaq	(%rdi,%rbx,1), %rax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	inf, .Lfunc_end1-inf
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB7_8:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	main, .Lfunc_end7-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

