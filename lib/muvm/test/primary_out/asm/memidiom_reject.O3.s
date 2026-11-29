	.att_syntax
	.file "muvm"

	.text
	.globl	overlap                         # -- Begin function overlap
	.p2align	4
	.type	overlap,@function
overlap:                                # @overlap
	.cfi_startproc
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
	movq	%rdi, %r9
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	$7, (%r9)
	leaq	1(%r8), %rax
	leaq	8(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB1_5
.Lfunc_end1:
	.size	overlap, .Lfunc_end1-overlap
	.cfi_endproc
                                        # -- End function


	.text
	.globl	stride2                         # -- Begin function stride2
	.p2align	4
	.type	stride2,@function
stride2:                                # @stride2
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	.cfi_def_cfa_offset 24
	movq	%rdx, %r8
# %bb.0:
.LBB20_24:
	xorl	%r9d, %r9d
	xorl	%eax, %eax
	movq	%rdi, %rcx
# %bb.1:
.LBB20_25:
	cmpq	%r8, %r9
	jb	.LBB20_26
# %bb.3:
.LBB20_27:
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB20_26:
	movq	%rcx, %rdx
	movq	%rax, %r11
	addq	%r11, %rdx
	movb	%sil, (%rdx)
	leaq	1(%r9), %rdx
	leaq	2(%rax), %rbx
	leaq	1(%rcx), %r12
	movq	%rdx, %r9
	movq	%rbx, %rax
	movq	%r12, %rcx
	jmp	.LBB20_25
.Lfunc_end20:
	.size	stride2, .Lfunc_end20-stride2
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

