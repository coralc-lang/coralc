	.att_syntax
	.file "muvm"

	.text
	.globl	mul_pow2                        # -- Begin function mul_pow2
	.p2align	4
	.type	mul_pow2,@function
mul_pow2:                               # @mul_pow2
	.cfi_startproc
	movq	%rsi, %r8
# %bb.0:
.LBB1_4:
	imulq	$16, %rdi, %rsi
	imulq	$2, %rdi
	imulq	$8, %r8
	addq	%rdi, %rsi
	leaq	(%rsi,%r8,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	mul_pow2, .Lfunc_end1-mul_pow2
	.cfi_endproc
                                        # -- End function


	.text
	.globl	udiv_1                          # -- Begin function udiv_1
	.p2align	4
	.type	udiv_1,@function
udiv_1:                                 # @udiv_1
	.cfi_startproc
# %bb.0:
.LBB14_16:
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	$1, %r10
	divq	%r10
	movq	%rax, %rsi
	movq	%rsi, %rax
	xorq	%rdx, %rdx
	movq	$4, %r10
	divq	%r10
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	udiv_1, .Lfunc_end14-udiv_1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	urem_1                          # -- Begin function urem_1
	.p2align	4
	.type	urem_1,@function
urem_1:                                 # @urem_1
	.cfi_startproc
# %bb.0:
.LBB22_24:
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	$1, %r10
	divq	%r10
	movq	%rdx, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	urem_1, .Lfunc_end22-urem_1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	smin_same                       # -- Begin function smin_same
	.p2align	4
	.type	smin_same,@function
smin_same:                              # @smin_same
	.cfi_startproc
# %bb.0:
.LBB27_29:
	movq	%rdi, %r8
	movq	%rdi, %r11
	cmpq	%r11, %r8
	cmovg	%r11, %r8
	movq	%rdi, %rsi
	movq	%rdi, %r11
	cmpq	%r11, %rsi
	cmovg	%r11, %rsi
	leaq	(%r8,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end27:
	.size	smin_same, .Lfunc_end27-smin_same
	.cfi_endproc
                                        # -- End function


	.text
	.globl	lex_chain                       # -- Begin function lex_chain
	.p2align	4
	.type	lex_chain,@function
lex_chain:                              # @lex_chain
	.cfi_startproc
	movq	%rsi, %r8
	movq	%rdi, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB34_38:
	addq	$4, %r8
	addq	%r8, %rsi
	leaq	(%rdi,%rsi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end34:
	.size	lex_chain, .Lfunc_end34-lex_chain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	ext_chain                       # -- Begin function ext_chain
	.p2align	4
	.type	ext_chain,@function
ext_chain:                              # @ext_chain
	.cfi_startproc
# %bb.0:
.LBB43_45:
	movslq	%edi, %rdi
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end43:
	.size	ext_chain, .Lfunc_end43-ext_chain
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

