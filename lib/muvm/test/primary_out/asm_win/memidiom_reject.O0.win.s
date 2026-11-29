	.text
	.globl	overlap                         # -- Begin function overlap
	.p2align	4
	.def	overlap; .scl 2; .type 32; .endef
overlap:                                # @overlap
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	retq
# %bb.2:
.LBB1_6:
	movq	%rdi, %r9
	movq	%r8, %r11
	addq	%r11, %r9
	movq	$7, (%r9)
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	stride2                         # -- Begin function stride2
	.p2align	4
	.def	stride2; .scl 2; .type 32; .endef
stride2:                                # @stride2
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB20_24:
	xorl	%r9d, %r9d
# %bb.1:
.LBB20_25:
	cmpq	%r8, %r9
	jb	.LBB20_26
# %bb.3:
.LBB20_27:
	retq
# %bb.2:
.LBB20_26:
	movq	%rdi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	leaq	(%r9,%r9,1), %rax
	movq	%rax, %r11
	addq	%r11, %rcx
	movb	%sil, (%rcx)
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB20_25
.Lfunc_end20:
                                        # -- End function



