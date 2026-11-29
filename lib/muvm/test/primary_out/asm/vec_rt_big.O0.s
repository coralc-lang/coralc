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
	subq	$2048, %rsp
	movq	%rdi, %r8
# %bb.0:
.LBB1_3:
	leaq	-1024(%rbp), %rsi
	leaq	-2048(%rbp), %rdi
	movq	%r8, (%rsi)
	leaq	-1016(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-1008(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-1000(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-992(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-984(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-976(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-968(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-960(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-952(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-944(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-936(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-928(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-920(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-912(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-904(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-896(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-888(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-880(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-872(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-864(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-856(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-848(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-840(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-832(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-824(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-816(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-808(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-800(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-792(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-784(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-776(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-768(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-760(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-752(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-744(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-736(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-728(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-720(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-712(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-704(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-696(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-688(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-680(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-672(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-664(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-656(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-648(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-640(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-632(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-624(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-616(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-608(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-600(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-592(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-584(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-576(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-568(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-560(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-552(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-544(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-536(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-528(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-520(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-512(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-504(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-496(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-488(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-480(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-472(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-464(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-456(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-448(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-440(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-432(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-424(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-416(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-408(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-400(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-392(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-384(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-376(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-368(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-360(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-352(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-344(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-336(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-328(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-320(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-312(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-304(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-296(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-288(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-280(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-272(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-264(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-256(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-248(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-240(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-232(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-224(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-216(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-208(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-200(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-192(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-184(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-176(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-168(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-160(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-152(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-144(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-136(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-128(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-120(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-112(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-104(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-96(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-88(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-80(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-72(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-64(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-56(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-48(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-40(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-32(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-24(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-16(%rbp), %rax
	movq	%r8, (%rax)
	leaq	-8(%rbp), %rax
	movq	%r8, (%rax)
	xorl	%r8d, %r8d
# %bb.1:
.LBB1_4:
	cmpq	$128, %r8
	jl	.LBB1_5
# %bb.4:
.LBB1_7:
	movq	(%rdi), %rsi
	leaq	-1032(%rbp), %rdi
	movq	(%rdi), %rdi
	leaq	(%rsi,%rdi,1), %rax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	movq	%rsi, %r9
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %r9
	movq	(%r9), %r9
	imulq	$3, %r9
	movq	%rdi, %rax
	movq	%r8, %r11
	imulq	$8, %r11
	addq	%r11, %rax
	movq	%r9, (%rax)
# %bb.3:
.LBB1_6:
	leaq	1(%r8), %r9
	movq	%r9, %r8
	jmp	.LBB1_4
.Lfunc_end1:
	.size	f, .Lfunc_end1-f
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

