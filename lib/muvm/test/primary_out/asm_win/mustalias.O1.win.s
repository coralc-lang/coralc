	.text
	.globl	ma                              # -- Begin function ma
	.p2align	4
	.def	ma; .scl 2; .type 32; .endef
ma:                                     # @ma
	pushq	%rbx
	movq	%rcx, %rdi
# %bb.0:
.LBB2_4:
	xorl	%r9d, %r9d
	movq	$1, %rax
# %bb.1:
.LBB2_5:
	imulq	$8, %r9, %rbx
	leaq	arr(%rip), %rdx
	movq	%rbx, %r11
	addq	%r11, %rdx
	movq	(%rdx), %rdx
	cmpq	%rdi, %r9
	jb	.LBB2_6
# %bb.3:
.LBB2_7:
	popq	%rbx
	retq
# %bb.2:
.LBB2_6:
	imulq	$8, %rax, %rcx
	leaq	arr(%rip), %rbx
	movq	%rcx, %r11
	addq	%r11, %rbx
	movq	%rdx, (%rbx)
	leaq	1(%r9), %rcx
	leaq	1(%rax), %rdx
	movq	%rcx, %r9
	movq	%rdx, %rax
	jmp	.LBB2_5
.Lfunc_end2:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	arr
arr:
	.zero 512


