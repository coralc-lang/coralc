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
	cmpq	%rsi, %rdi
	setl	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %rax
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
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
	cmpq	%rsi, %rdi
	setg	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %rax
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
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
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	%rdi, %rbx
# %bb.0:
.LBB15_17:
	movq	%rbx, %rdi
	movq	$7, %rsi
	call	mn
	movq	%rax, %r12
	movq	%rbx, %rdi
	movq	$7, %rsi
	call	mx
	movq	%rax, %rdi
	leaq	(%r12,%rdi,1), %rsi
	movl	%esi, %eax
	addq	$8, %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end15:
	.size	main, .Lfunc_end15-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

