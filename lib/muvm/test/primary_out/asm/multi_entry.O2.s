	.att_syntax
	.file "muvm"

	.text
	.globl	multi                           # -- Begin function multi
	.p2align	4
	.type	multi,@function
multi:                                  # @multi
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
	movq	%rdx, %rdi
# %bb.0:
.LBB1_5:
	leaq	71(%rdi), %rax
	leaq	71(%rsi), %r8
	cmpq	%rsi, %rax
	setbe	%al
	movzbl	%al, %eax
	cmpq	%rdi, %r8
	setbe	%r8b
	movzbl	%r8b, %r8d
	orl	%r8d, %eax
	testl	%eax, %eax
	je	.Lphi1_51_f
	jmp	.LBB1_75
.Lphi1_51_f:
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%rdi, %rdx
# %bb.1:
.LBB1_8:
	cmpq	$64, %r8
	jb	.LBB1_9
# %bb.3:
.LBB1_10:
	xorl	%eax, %eax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_9:
	movq	(%rdx), %r9
	movq	%r9, (%rax)
	leaq	1(%r8), %r9
	leaq	8(%rax), %rcx
	leaq	8(%rdx), %rbx
	movq	%r9, %r8
	movq	%rcx, %rax
	movq	%rbx, %rdx
	jmp	.LBB1_8
# %bb.4:
.LBB1_75:
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	16(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	16(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	32(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	32(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	48(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	48(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	64(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	64(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	80(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	80(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	96(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	96(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	112(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	112(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	128(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	128(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	144(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	144(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	160(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	160(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	176(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	176(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	192(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	192(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	208(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	208(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	224(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	224(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	240(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	240(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	256(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	256(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	272(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	272(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	288(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	288(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	304(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	304(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	320(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	320(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	336(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	336(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	352(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	352(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	368(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	368(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	384(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	384(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	400(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	400(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	416(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	416(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	432(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	432(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	448(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	448(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	464(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	464(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	480(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	480(%rsi), %r11
	movups	%xmm0, (%r11)
	leaq	496(%rdi), %r11
	movups	(%r11), %xmm0
	leaq	496(%rsi), %r11
	movups	%xmm0, (%r11)
	jmp	.LBB1_10
.Lfunc_end1:
	.size	multi, .Lfunc_end1-multi
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

