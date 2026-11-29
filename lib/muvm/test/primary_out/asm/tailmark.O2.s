	.att_syntax
	.file "muvm"

	.text
	.globl	rec                             # -- Begin function rec
	.p2align	4
	.type	rec,@function
rec:                                    # @rec
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB1_3:
	testq	%rdi, %rdi
	je	.LBB1_4
# %bb.2:
.LBB1_5:
	subq	$1, %rdi
	addq	$8, %rsp
	jmp	rec
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	rec, .Lfunc_end1-rec
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fwd                             # -- Begin function fwd
	.p2align	4
	.type	fwd,@function
fwd:                                    # @fwd
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB16_18:
	addq	$8, %rsp
	jmp	ext@PLT
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end16:
	.size	fwd, .Lfunc_end16-fwd
	.cfi_endproc
                                        # -- End function


	.text
	.globl	notail                          # -- Begin function notail
	.p2align	4
	.type	notail,@function
notail:                                 # @notail
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
	movq	%rsi, %rbx
# %bb.0:
.LBB21_24:
	call	ext@PLT
	movq	%rax, %rsi
	leaq	(%rsi,%rbx,1), %rax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	notail, .Lfunc_end21-notail
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

