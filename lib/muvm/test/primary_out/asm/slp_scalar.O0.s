	.att_syntax
	.file "muvm"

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
	subq	$192, %rsp
# %bb.0:
.LBB1_2:
	leaq	-64(%rbp), %r11
	movq	(%r11), %rax
	leaq	-128(%rbp), %r11
	movq	(%r11), %r9
	addq	%r9, %rax
	leaq	-192(%rbp), %r11
	movq	%rax, (%r11)
	leaq	-48(%rbp), %r8
	movq	(%r8), %r8
	leaq	-112(%rbp), %rsi
	movq	(%rsi), %rsi
	addq	%rsi, %r8
	leaq	-176(%rbp), %rsi
	movq	%r8, (%rsi)
	leaq	-192(%rbp), %r11
	movq	(%r11), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

