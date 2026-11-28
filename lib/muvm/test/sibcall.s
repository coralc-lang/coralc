	.att_syntax
	.file "muvm"

	.text
	.globl	leaf                            # -- Begin function leaf
	.p2align	4
	.type	leaf,@function
leaf:                                   # @leaf
	.cfi_startproc
# %bb.0:
.LBB1_3:
	addq	$1, %rdi
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	leaf, .Lfunc_end1-leaf
	.cfi_endproc
                                        # -- End function


	.text
	.globl	wrap                            # -- Begin function wrap
	.p2align	4
	.type	wrap,@function
wrap:                                   # @wrap
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB7_9:
	leaq	-16(%rbp), %r11
	movq	%rdi, (%r11)
	leaq	-16(%rbp), %r11
	movq	(%r11), %rsi
	movq	%rsi, %rdi
	movq	%rbp, %rsp
	popq	%rbp
	jmp	leaf
	movq	%rdi, %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	wrap, .Lfunc_end7-wrap
	.cfi_endproc
                                        # -- End function


	.text
	.globl	wflat                           # -- Begin function wflat
	.p2align	4
	.type	wflat,@function
wflat:                                  # @wflat
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB17_19:
	addq	$8, %rsp
	jmp	leaf
	movq	%rsi, %rax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end17:
	.size	wflat, .Lfunc_end17-wflat
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB22_23:
	movq	$41, %rdi
	call	wrap
	movq	%rax, %rbx
	movq	$1, %rdi
	call	wflat
	movq	%rax, %rdi
	movq	%rbx, %rsi
	addq	%rdi, %rsi
	movl	%esi, %eax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	main, .Lfunc_end22-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

