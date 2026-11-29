	.att_syntax
	.file "muvm"

	.text
	.globl	use_in_taken                    # -- Begin function use_in_taken
	.p2align	4
	.type	use_in_taken,@function
use_in_taken:                           # @use_in_taken
	.cfi_startproc
# %bb.0:
.LBB1_3:
	cmpq	$42, %rdi
	jl	.LBB1_4
# %bb.2:
.LBB1_5:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_4:
	leaq	1(%rdi), %rsi
	cmpq	$42, %rdi
	setl	%dil
	movzbl	%dil, %edi
	movq	$99, %rax
	movq	$7, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	use_in_taken, .Lfunc_end1-use_in_taken
	.cfi_endproc
                                        # -- End function


	.text
	.globl	use_in_else                     # -- Begin function use_in_else
	.p2align	4
	.type	use_in_else,@function
use_in_else:                            # @use_in_else
	.cfi_startproc
# %bb.0:
.LBB18_20:
	cmpq	$42, %rdi
	jl	.LBB18_21
# %bb.2:
.LBB18_22:
	leaq	1(%rdi), %rsi
	cmpq	$42, %rdi
	setl	%dil
	movzbl	%dil, %edi
	movq	$99, %rax
	movq	$7, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB18_21:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end18:
	.size	use_in_else, .Lfunc_end18-use_in_else
	.cfi_endproc
                                        # -- End function


	.text
	.globl	use_both_after                  # -- Begin function use_both_after
	.p2align	4
	.type	use_both_after,@function
use_both_after:                         # @use_both_after
	.cfi_startproc
# %bb.0:
.LBB30_32:
	cmpq	$42, %rdi
	setl	%sil
	movzbl	%sil, %esi
	cmpq	$42, %rdi
	jl	.LBB30_33
# %bb.2:
.LBB30_34:
	leaq	2(%rdi), %r8
	cmpq	$42, %rdi
	jge	.LBB30_34
# %bb.1:
.LBB30_33:
	leaq	1(%rdi), %r8
	cmpq	$42, %rdi
	jge	.LBB30_34
	jmp	.LBB30_33
.Lfunc_end30:
	.size	use_both_after, .Lfunc_end30-use_both_after
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

