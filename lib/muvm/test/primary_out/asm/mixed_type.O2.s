	.att_syntax
	.file "muvm"

	.text
	.globl	mix                             # -- Begin function mix
	.p2align	4
	.type	mix,@function
mix:                                    # @mix
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	.cfi_def_cfa_offset 16
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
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
	je	.Lphi1_45_f
	jmp	.LBB1_70
.Lphi1_45_f:
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%rdi, %rdx
# %bb.1:
.LBB1_5:
	cmpq	$64, %r8
	jb	.LBB1_6
# %bb.3:
.LBB1_7:
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	movq	(%rdx), %r9
	movq	%r9, (%rax)
	leaq	1(%r8), %r9
	leaq	4(%rax), %rcx
	leaq	8(%rdx), %rbx
	movq	%r9, %r8
	movq	%rcx, %rax
	movq	%rbx, %rdx
	jmp	.LBB1_5
# %bb.4:
.LBB1_70:
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	8(%rsi), %rsi
	leaq	16(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	16(%rsi), %rsi
	leaq	32(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	24(%rsi), %rsi
	leaq	48(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	32(%rsi), %rsi
	leaq	64(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	40(%rsi), %rsi
	leaq	80(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	48(%rsi), %rsi
	leaq	96(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	56(%rsi), %rsi
	leaq	112(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	64(%rsi), %rsi
	leaq	128(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	72(%rsi), %rsi
	leaq	144(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	80(%rsi), %rsi
	leaq	160(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	88(%rsi), %rsi
	leaq	176(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	96(%rsi), %rsi
	leaq	192(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	104(%rsi), %rsi
	leaq	208(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	112(%rsi), %rsi
	leaq	224(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	120(%rsi), %rsi
	leaq	240(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	128(%rsi), %rsi
	leaq	256(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	136(%rsi), %rsi
	leaq	272(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	144(%rsi), %rsi
	leaq	288(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	152(%rsi), %rsi
	leaq	304(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	160(%rsi), %rsi
	leaq	320(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	168(%rsi), %rsi
	leaq	336(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	176(%rsi), %rsi
	leaq	352(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	184(%rsi), %rsi
	leaq	368(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	192(%rsi), %rsi
	leaq	384(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	200(%rsi), %rsi
	leaq	400(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	208(%rsi), %rsi
	leaq	416(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	216(%rsi), %rsi
	leaq	432(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	224(%rsi), %rsi
	leaq	448(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	232(%rsi), %rsi
	leaq	464(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	240(%rsi), %rsi
	leaq	480(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	leaq	248(%rsi), %rsi
	leaq	496(%rdi), %rdi
	movups	(%rdi), %xmm0
	movups	%xmm0, (%rsi)
	jmp	.LBB1_7
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

