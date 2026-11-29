	.att_syntax
	.file "muvm"

	.text
	.globl	xor2                            # -- Begin function xor2
	.p2align	4
	.type	xor2,@function
xor2:                                   # @xor2
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorq	$9, %rdi
	movq	%rdi, %rax
	xorq	$9, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	xor2, .Lfunc_end1-xor2
	.cfi_endproc
                                        # -- End function


	.text
	.globl	addinv                          # -- Begin function addinv
	.p2align	4
	.type	addinv,@function
addinv:                                 # @addinv
	.cfi_startproc
# %bb.0:
.LBB9_11:
	addq	$100, %rdi
	leaq	-100(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end9:
	.size	addinv, .Lfunc_end9-addinv
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

