	.att_syntax
	.file "muvm"

	.text
	.globl	aloader                         # -- Begin function aloader
	.p2align	4
	.type	aloader,@function
aloader:                                # @aloader
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB1_3:
	movq	(%rdi), %rax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	aloader, .Lfunc_end1-aloader
	.cfi_endproc
                                        # -- End function


	.text
	.globl	astore                          # -- Begin function astore
	.p2align	4
	.type	astore,@function
astore:                                 # @astore
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB6_9:
	movq	%rsi, (%rdi)
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end6:
	.size	astore, .Lfunc_end6-astore
	.cfi_endproc
                                        # -- End function


	.text
	.globl	armw                            # -- Begin function armw
	.p2align	4
	.type	armw,@function
armw:                                   # @armw
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB12_15:
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	movq	(%rcx), %rax
.Larmw_rmw16:
	movq	%rax, %r8
	addq	%rdx, %r8
	lock	cmpxchgq %r8, (%rcx)
	jne	.Larmw_rmw16
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end12:
	.size	armw, .Lfunc_end12-armw
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB18_19:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end18:
	.size	main, .Lfunc_end18-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

