	.att_syntax
	.file "muvm"

	.text
	.globl	fill8                           # -- Begin function fill8
	.p2align	4
	.type	fill8,@function
fill8:                                  # @fill8
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_6:
	cmpq	%r8, %r9
	jb	.LBB1_7
# %bb.3:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_7:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movb	%sil, (%rax)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB1_6
.Lfunc_end1:
	.size	fill8, .Lfunc_end1-fill8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	copy8                           # -- Begin function copy8
	.p2align	4
	.type	copy8,@function
copy8:                                  # @copy8
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB21_25:
	xorl	%r9d, %r9d
# %bb.1:
.LBB21_26:
	cmpq	%r8, %r9
	jb	.LBB21_27
# %bb.3:
.LBB21_28:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB21_27:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movzbl	(%rcx), %ecx
	movb	%cl, (%rax)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB21_26
.Lfunc_end21:
	.size	copy8, .Lfunc_end21-copy8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	memeq8                          # -- Begin function memeq8
	.p2align	4
	.type	memeq8,@function
memeq8:                                 # @memeq8
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB40_44:
	xorl	%r9d, %r9d
# %bb.1:
.LBB40_45:
	cmpq	%r8, %r9
	jb	.LBB40_46
# %bb.4:
.LBB40_48:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB40_46:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movzbl	(%rax), %eax
	movzbl	(%rcx), %ecx
	cmpl	%ecx, %eax
	je	.LBB40_47
# %bb.5:
.LBB40_49:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB40_47:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB40_45
.Lfunc_end40:
	.size	memeq8, .Lfunc_end40-memeq8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	memeq64                         # -- Begin function memeq64
	.p2align	4
	.type	memeq64,@function
memeq64:                                # @memeq64
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB64_68:
	xorl	%r9d, %r9d
# %bb.1:
.LBB64_69:
	cmpq	%r8, %r9
	jb	.LBB64_70
# %bb.4:
.LBB64_72:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB64_70:
	movq	%rdi, %rax
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rax), %rax
	movq	(%rcx), %rcx
	cmpq	%rcx, %rax
	je	.LBB64_71
# %bb.5:
.LBB64_73:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB64_71:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB64_69
.Lfunc_end64:
	.size	memeq64, .Lfunc_end64-memeq64
	.cfi_endproc
                                        # -- End function


	.text
	.globl	diffany                         # -- Begin function diffany
	.p2align	4
	.type	diffany,@function
diffany:                                # @diffany
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB88_92:
	xorl	%r9d, %r9d
	xorl	%eax, %eax
# %bb.1:
.LBB88_93:
	cmpq	%r8, %r9
	jb	.LBB88_94
# %bb.4:
.LBB88_96:
	testq	%rax, %rax
	setne	%al
	movzbl	%al, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB88_94:
	movq	%rdi, %rdx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rdx
	movq	%rsi, %rcx
	movq	%r9, %r11
	imulq	$8, %r11
	addq	%r11, %rcx
	movq	(%rdx), %rdx
	movq	(%rcx), %rcx
	xorq	%rcx, %rdx
	movq	%rax, %rcx
	orq	%rdx, %rcx
# %bb.3:
.LBB88_95:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	movq	%rcx, %rax
	jmp	.LBB88_93
.Lfunc_end88:
	.size	diffany, .Lfunc_end88-diffany
	.cfi_endproc
                                        # -- End function


	.text
	.globl	popcnt                          # -- Begin function popcnt
	.p2align	4
	.type	popcnt,@function
popcnt:                                 # @popcnt
	.cfi_startproc
# %bb.0:
.LBB114_116:
	movq	%rdi, %rsi
	xorl	%r8d, %r8d
# %bb.1:
.LBB114_117:
	testq	%rsi, %rsi
	jne	.LBB114_118
# %bb.4:
.LBB114_120:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB114_118:
	movq	%rsi, %rax
	andq	$1, %rax
	leaq	(%r8,%rax,1), %r9
	movq	%rsi, %r8
	shr	$1, %r8
# %bb.3:
.LBB114_119:
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB114_117
.Lfunc_end114:
	.size	popcnt, .Lfunc_end114-popcnt
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

