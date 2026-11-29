	.text
	.globl	arrcpy                          # -- Begin function arrcpy
	.p2align	4
	.def	arrcpy; .scl 2; .type 32; .endef
arrcpy:                                 # @arrcpy
	subq	$8, %rsp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	movq	$512, %r8
	addq	$32, %rsp
	addq	$8, %rsp
	jmp	__muvm_intrinsic_memcpy
	addq	$8, %rsp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memcpy         # -- Begin function __muvm_intrinsic_memcpy
	.p2align	4
	.def	__muvm_intrinsic_memcpy; .scl 2; .type 32; .endef
__muvm_intrinsic_memcpy:                # @__muvm_intrinsic_memcpy
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$120, %rsp
	movdqa	%xmm15, 0(%rsp)
	movq	%rcx, %r9
	movq	%rdx, %rcx
	movq	%r8, %rdi
# %bb.0:
.LBB24_28:
	movq	%rdi, %rsi
	shr	$3, %rsi
	movq	%rdi, %r14
	shr	$4, %r14
	movq	%r14, %r15
	shl	$1, %r15
	movq	%rsi, %r8
	shl	$3, %r8
	movq	%r9, %rax
	movq	%r8, %r11
	addq	%r11, %rax
	movq	%rcx, %rdx
	movq	%r8, %r11
	addq	%r11, %rdx
	xorl	%r10d, %r10d
	movq	%r10, -48(%rbp)
	movq	%r9, %r10
	movq	%r10, -64(%rbp)
	movq	%rcx, %r10
	movq	%r10, -80(%rbp)
# %bb.1:
.LBB24_29:
	movq	-48(%rbp), %r10
	cmpq	%r14, %r10
	jb	.LBB24_30
# %bb.3:
.LBB24_31:
	cmpq	%rsi, %r14
	jae	.Lphi24_57_f
	jmp	.LBB24_32
.Lphi24_57_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	movq	%rdx, %rcx
# %bb.5:
.LBB24_33:
	cmpq	%rdi, %rsi
	jb	.LBB24_34
# %bb.7:
.LBB24_35:
	movdqa	0(%rsp), %xmm15
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB24_30:
	movq	-48(%rbp), %r10
	addq	$1, %r10
	movq	%r10, -56(%rbp)
	movq	-80(%rbp), %r11
	movups	(%r11), %xmm0
	movq	-64(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	-64(%rbp), %r11
	leaq	16(%r11), %r10
	movq	%r10, -72(%rbp)
	movq	-80(%rbp), %r11
	leaq	16(%r11), %r10
	movq	%r10, -88(%rbp)
	movq	-56(%rbp), %r10
	movq	%r10, -48(%rbp)
	movq	-72(%rbp), %r10
	movq	%r10, -64(%rbp)
	movq	-88(%rbp), %r10
	movq	%r10, -80(%rbp)
	jmp	.LBB24_29
# %bb.4:
.LBB24_32:
	leaq	1(%r14), %r10
	movq	%r10, -104(%rbp)
	movq	%r14, %r10
	shl	$3, %r10
	movq	%r10, -120(%rbp)
	movq	%r9, %r14
	movq	-120(%rbp), %r11
	addq	%r11, %r14
	movq	%rcx, %r10
	movq	-120(%rbp), %r11
	addq	%r11, %r10
	movq	%r10, -128(%rbp)
	movq	-128(%rbp), %r11
	movq	(%r11), %r10
	movq	%r10, -136(%rbp)
	movq	-136(%rbp), %r10
	movq	%r10, (%r14)
	movq	-104(%rbp), %r14
	jmp	.LBB24_31
# %bb.6:
.LBB24_34:
	leaq	1(%rsi), %rbx
	movzbl	(%rcx), %esi
	movb	%sil, (%r9)
	leaq	1(%r9), %r12
	leaq	1(%rcx), %r13
	movq	%rbx, %rsi
	movq	%r12, %r9
	movq	%r13, %rcx
	jmp	.LBB24_33
.Lfunc_end24:
                                        # -- End function



