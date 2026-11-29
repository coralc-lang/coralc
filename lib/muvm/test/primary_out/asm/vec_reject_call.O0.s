	.att_syntax
	.file "muvm"

	.text
	.globl	side                            # -- Begin function side
	.p2align	4
	.type	side,@function
side:                                   # @side
	.cfi_startproc
# %bb.0:
.LBB1_2:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	side, .Lfunc_end1-side
	.cfi_endproc
                                        # -- End function


	.text
	.globl	f                               # -- Begin function f
	.p2align	4
	.type	f,@function
f:                                      # @f
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	subq	$264, %rsp
# %bb.0:
.LBB5_6:
	leaq	-152(%rbp), %rdi
	leaq	-280(%rbp), %rbx
	xorl	%r12d, %r12d
# %bb.1:
.LBB5_7:
	cmpq	$16, %r12
	jl	.LBB5_8
# %bb.4:
.LBB5_10:
	xorl	%eax, %eax
	leaq	-24(%rbp), %rsp
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB5_8:
	movq	%rdi, %rsi
	movq	%r12, %r11
	imulq	$8, %r11
	addq	%r11, %rsi
	movq	(%rsi), %r13
	call	side
	movq	%rax, %r8
	leaq	(%r13,%r8,1), %rsi
	movq	%rbx, %r8
	movq	%r12, %r11
	imulq	$8, %r11
	addq	%r11, %r8
	movq	%rsi, (%r8)
# %bb.3:
.LBB5_9:
	leaq	1(%r12), %rsi
	movq	%rsi, %r12
	jmp	.LBB5_7
.Lfunc_end5:
	.size	f, .Lfunc_end5-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

