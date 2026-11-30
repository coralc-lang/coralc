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
	pushq	%rbx
	.cfi_offset %rbx, -24
	subq	$2248, %rsp
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	leaq	-1032(%rbp), %rsi
	leaq	-2056(%rbp), %rdi
	movq	%r8, -1032(%rbp)
	movq	%r8, -1024(%rbp)
	movq	%r8, -1016(%rbp)
	movq	%r8, -1008(%rbp)
	movq	%r8, -1000(%rbp)
	movq	%r8, -992(%rbp)
	movq	%r8, -984(%rbp)
	movq	%r8, -976(%rbp)
	movq	%r8, -968(%rbp)
	movq	%r8, -960(%rbp)
	movq	%r8, -952(%rbp)
	movq	%r8, -944(%rbp)
	movq	%r8, -936(%rbp)
	movq	%r8, -928(%rbp)
	movq	%r8, -920(%rbp)
	movq	%r8, -912(%rbp)
	movq	%r8, -904(%rbp)
	movq	%r8, -896(%rbp)
	movq	%r8, -888(%rbp)
	movq	%r8, -880(%rbp)
	movq	%r8, -872(%rbp)
	movq	%r8, -864(%rbp)
	movq	%r8, -856(%rbp)
	movq	%r8, -848(%rbp)
	movq	%r8, -840(%rbp)
	movq	%r8, -832(%rbp)
	movq	%r8, -824(%rbp)
	movq	%r8, -816(%rbp)
	movq	%r8, -808(%rbp)
	movq	%r8, -800(%rbp)
	movq	%r8, -792(%rbp)
	movq	%r8, -784(%rbp)
	movq	%r8, -776(%rbp)
	movq	%r8, -768(%rbp)
	movq	%r8, -760(%rbp)
	movq	%r8, -752(%rbp)
	movq	%r8, -744(%rbp)
	movq	%r8, -736(%rbp)
	movq	%r8, -728(%rbp)
	movq	%r8, -720(%rbp)
	movq	%r8, -712(%rbp)
	movq	%r8, -704(%rbp)
	movq	%r8, -696(%rbp)
	movq	%r8, -688(%rbp)
	movq	%r8, -680(%rbp)
	movq	%r8, -672(%rbp)
	movq	%r8, -664(%rbp)
	movq	%r8, -656(%rbp)
	movq	%r8, -648(%rbp)
	movq	%r8, -640(%rbp)
	movq	%r8, -632(%rbp)
	movq	%r8, -624(%rbp)
	movq	%r8, -616(%rbp)
	movq	%r8, -608(%rbp)
	movq	%r8, -600(%rbp)
	movq	%r8, -592(%rbp)
	movq	%r8, -584(%rbp)
	movq	%r8, -576(%rbp)
	movq	%r8, -568(%rbp)
	movq	%r8, -560(%rbp)
	movq	%r8, -552(%rbp)
	movq	%r8, -544(%rbp)
	movq	%r8, -536(%rbp)
	movq	%r8, -528(%rbp)
	movq	%r8, -520(%rbp)
	movq	%r8, -512(%rbp)
	movq	%r8, -504(%rbp)
	movq	%r8, -496(%rbp)
	movq	%r8, -488(%rbp)
	movq	%r8, -480(%rbp)
	movq	%r8, -472(%rbp)
	movq	%r8, -464(%rbp)
	movq	%r8, -456(%rbp)
	movq	%r8, -448(%rbp)
	movq	%r8, -440(%rbp)
	movq	%r8, -432(%rbp)
	movq	%r8, -424(%rbp)
	movq	%r8, -416(%rbp)
	movq	%r8, -408(%rbp)
	movq	%r8, -400(%rbp)
	movq	%r8, -392(%rbp)
	movq	%r8, -384(%rbp)
	movq	%r8, -376(%rbp)
	movq	%r8, -368(%rbp)
	movq	%r8, -360(%rbp)
	movq	%r8, -352(%rbp)
	movq	%r8, -344(%rbp)
	movq	%r8, -336(%rbp)
	movq	%r8, -328(%rbp)
	movq	%r8, -320(%rbp)
	movq	%r8, -312(%rbp)
	movq	%r8, -304(%rbp)
	movq	%r8, -296(%rbp)
	movq	%r8, -288(%rbp)
	movq	%r8, -280(%rbp)
	movq	%r8, -272(%rbp)
	movq	%r8, -264(%rbp)
	movq	%r8, -256(%rbp)
	movq	%r8, -248(%rbp)
	movq	%r8, -240(%rbp)
	movq	%r8, -232(%rbp)
	movq	%r8, -224(%rbp)
	movq	%r8, -216(%rbp)
	movq	%r8, -208(%rbp)
	movq	%r8, -200(%rbp)
	movq	%r8, -192(%rbp)
	movq	%r8, -184(%rbp)
	movq	%r8, -176(%rbp)
	movq	%r8, -168(%rbp)
	movq	%r8, -160(%rbp)
	movq	%r8, -152(%rbp)
	movq	%r8, -144(%rbp)
	movq	%r8, -136(%rbp)
	movq	%r8, -128(%rbp)
	movq	%r8, -120(%rbp)
	movq	%r8, -112(%rbp)
	movq	%r8, -104(%rbp)
	movq	%r8, -96(%rbp)
	movq	%r8, -88(%rbp)
	movq	%r8, -80(%rbp)
	movq	%r8, -72(%rbp)
	movq	%r8, -64(%rbp)
	movq	%r8, -56(%rbp)
	movq	%r8, -48(%rbp)
	movq	%r8, -40(%rbp)
	movq	%r8, -32(%rbp)
	movq	%r8, -24(%rbp)
	movq	%r8, -16(%rbp)
	movq	$3, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	xorl	%r8d, %r8d
	movq	%rsi, %rax
	movq	%rdi, %rdx
# %bb.1:
.LBB1_4:
	cmpq	$128, %r8
	jl	.LBB1_5
# %bb.3:
.LBB1_7:
	movq	-2056(%rbp), %rsi
	movq	-1040(%rbp), %rdi
	leaq	(%rsi,%rdi,1), %rax
	leaq	-8(%rbp), %rsp
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movups	(%rax), %xmm1
	movaps	%xmm1, %xmm15
	movups	%xmm15, -2248(%rbp)
	movaps	%xmm0, %xmm15
	movups	%xmm15, -2232(%rbp)
	movq	-2248(%rbp), %r10
	movq	-2232(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -2216(%rbp)
	movq	-2240(%rbp), %r10
	movq	-2224(%rbp), %r11
	imulq	%r11, %r10
	movq	%r10, -2208(%rbp)
	movups	-2216(%rbp), %xmm2
	movups	%xmm2, (%rdx)
	leaq	2(%r8), %r9
	leaq	16(%rax), %rcx
	leaq	16(%rdx), %rbx
	movq	%r9, %r8
	movq	%rcx, %rax
	movq	%rbx, %rdx
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

