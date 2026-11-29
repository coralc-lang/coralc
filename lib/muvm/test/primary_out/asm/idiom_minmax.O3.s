	.att_syntax
	.file "muvm"

	.text
	.globl	mn                              # -- Begin function mn
	.p2align	4
	.type	mn,@function
mn:                                     # @mn
	.cfi_startproc
# %bb.0:
.LBB1_4:
	movq	%rdi, %rax
	movq	%rsi, %r11
	cmpq	%r11, %rax
	cmovg	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	mn, .Lfunc_end1-mn
	.cfi_endproc
                                        # -- End function


	.text
	.globl	mx                              # -- Begin function mx
	.p2align	4
	.type	mx,@function
mx:                                     # @mx
	.cfi_startproc
# %bb.0:
.LBB8_11:
	movq	%rdi, %rax
	movq	%rsi, %r11
	cmpq	%r11, %rax
	cmovl	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	mx, .Lfunc_end8-mx
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB15_17:
	movq	%rdi, %r8
	movq	$7, %r11
	cmpq	%r11, %r8
	cmovg	%r11, %r8
	movq	%rdi, %rsi
	movq	$7, %r11
	cmpq	%r11, %rsi
	cmovl	%r11, %rsi
	leaq	(%r8,%rsi,1), %rdi
	movl	%edi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

