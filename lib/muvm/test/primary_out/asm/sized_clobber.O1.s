	.att_syntax
	.file "muvm"

	.text
	.globl	fwd                             # -- Begin function fwd
	.p2align	4
	.type	fwd,@function
fwd:                                    # @fwd
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB1_3:
	leaq	-16(%rbp), %r11
	movl	$10, (%r11)
	leaq	-12(%rbp), %rsi
	movl	$20, (%rsi)
	leaq	-16(%rbp), %r11
	movl	(%r11), %edi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	fwd, .Lfunc_end1-fwd
	.cfi_endproc
                                        # -- End function


	.text
	.globl	dead                            # -- Begin function dead
	.p2align	4
	.type	dead,@function
dead:                                   # @dead
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB16_18:
	leaq	-16(%rbp), %r11
	movl	$10, (%r11)
	leaq	-12(%rbp), %rsi
	movl	(%rsi), %esi
	leaq	-16(%rbp), %r11
	movl	$99, (%r11)
	movl	%esi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end16:
	.size	dead, .Lfunc_end16-dead
	.cfi_endproc
                                        # -- End function


	.text
	.globl	overlap                         # -- Begin function overlap
	.p2align	4
	.type	overlap,@function
overlap:                                # @overlap
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
# %bb.0:
.LBB29_31:
	leaq	-16(%rbp), %r11
	movq	$1234605616436508552, %r10
	movq	%r10, (%r11)
	leaq	-16(%rbp), %r11
	movl	(%r11), %edi
	movl	%edi, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end29:
	.size	overlap, .Lfunc_end29-overlap
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

