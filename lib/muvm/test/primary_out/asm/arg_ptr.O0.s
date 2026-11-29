	.att_syntax
	.file "muvm"

	.text
	.globl	write                           # -- Begin function write
	.p2align	4
	.type	write,@function
write:                                  # @write
	.cfi_startproc
# %bb.0:
.LBB1_4:
	movq	%rsi, (%rdi)
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	write, .Lfunc_end1-write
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
.LBB7_8:
	leaq	-24(%rbp), %rdi
	movq	$5, %rsi
	call	write
	leaq	-24(%rbp), %r11
	movq	(%r11), %rdi
	movl	%edi, %eax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	main, .Lfunc_end7-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

