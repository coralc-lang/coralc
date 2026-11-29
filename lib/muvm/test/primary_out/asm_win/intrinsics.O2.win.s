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
	subq	$56, %rsp
	movq	%rcx, %r9
	movq	%rdx, %rcx
	movq	%r8, %rdi
# %bb.0:
.LBB1_68:
	movq	%rdi, %rsi
	shr	$3, %rsi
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
	movq	%r9, %r14
	movq	%rcx, %r15
# %bb.1:
.LBB1_69:
	movq	-48(%rbp), %r10
	cmpq	%rsi, %r10
	jae	.Lphi1_79_f
	jmp	.LBB1_70
.Lphi1_79_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	movq	%rdx, %rcx
# %bb.3:
.LBB1_71:
	cmpq	%rdi, %rsi
	jb	.LBB1_72
# %bb.5:
.LBB1_73:
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB1_70:
	movq	-48(%rbp), %r10
	addq	$1, %r10
	movq	%r10, -56(%rbp)
	movq	(%r15), %r10
	movq	%r10, -88(%rbp)
	movq	-88(%rbp), %r10
	movq	%r10, (%r14)
	leaq	8(%r14), %r10
	movq	%r10, -64(%rbp)
	leaq	8(%r15), %r10
	movq	%r10, -72(%rbp)
	movq	-56(%rbp), %r10
	movq	%r10, -48(%rbp)
	movq	-64(%rbp), %r14
	movq	-72(%rbp), %r15
	jmp	.LBB1_69
# %bb.4:
.LBB1_72:
	leaq	1(%rsi), %rbx
	movzbl	(%rcx), %esi
	movb	%sil, (%r9)
	leaq	1(%r9), %r12
	leaq	1(%rcx), %r13
	movq	%rbx, %rsi
	movq	%r12, %r9
	movq	%r13, %rcx
	jmp	.LBB1_71
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memset         # -- Begin function __muvm_intrinsic_memset
	.p2align	4
	.def	__muvm_intrinsic_memset; .scl 2; .type 32; .endef
__muvm_intrinsic_memset:                # @__muvm_intrinsic_memset
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$8, %rsp
	movq	%rcx, %rax
	movl	%edx, %edi
	movq	%r8, %rsi
# %bb.0:
.LBB5_37:
	movq	%rsi, %r8
	shr	$3, %r8
	movq	%r8, %r9
	shl	$3, %r9
	movl	%edi, %ecx
	movzbl	%cl, %ecx
	movq	%rcx, %r12
	movabsq	$72340172838076673, %r11
	imulq	%r11, %r12
	movq	%rax, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	xorl	%r13d, %r13d
	movq	%rax, %r15
# %bb.1:
.LBB5_38:
	cmpq	%r8, %r13
	jae	.Lphi5_54_f
	jmp	.LBB5_39
.Lphi5_54_f:
	movq	%r9, %r8
	movq	%rcx, %rax
# %bb.3:
.LBB5_40:
	cmpq	%rsi, %r8
	jb	.LBB5_41
# %bb.5:
.LBB5_42:
	leaq	-40(%rbp), %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
# %bb.2:
.LBB5_39:
	leaq	1(%r13), %r14
	movq	%r12, (%r15)
	leaq	8(%r15), %r10
	movq	%r10, -48(%rbp)
	movq	%r14, %r13
	movq	-48(%rbp), %r15
	jmp	.LBB5_38
# %bb.4:
.LBB5_41:
	leaq	1(%r8), %rdx
	movb	%dil, (%rax)
	leaq	1(%rax), %rbx
	movq	%rdx, %r8
	movq	%rbx, %rax
	jmp	.LBB5_40
.Lfunc_end5:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memcmp         # -- Begin function __muvm_intrinsic_memcmp
	.p2align	4
	.def	__muvm_intrinsic_memcmp; .scl 2; .type 32; .endef
__muvm_intrinsic_memcmp:                # @__muvm_intrinsic_memcmp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB9_97:
	xorl	%ecx, %ecx
	movq	%rdi, %rbx
	movq	%rsi, %r9
# %bb.1:
.LBB9_98:
	cmpq	%r8, %rcx
	jb	.LBB9_99
# %bb.4:
.LBB9_102:
	xorl	%eax, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB9_99:
	movzbl	(%rbx), %r14d
	movzbl	(%r9), %eax
	leaq	1(%rcx), %rdx
	leaq	1(%rbx), %r12
	leaq	1(%r9), %r13
	cmpl	%eax, %r14d
	je	.Lphi9_112_f
	jmp	.LBB9_100
.Lphi9_112_f:
	movq	%rdx, %rcx
	movq	%r12, %rbx
	movq	%r13, %r9
	jmp	.LBB9_98
# %bb.3:
.LBB9_100:
	movzbl	%r14b, %r14d
	movzbl	%al, %eax
	subl	%eax, %r14d
	movl	%r14d, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end9:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_strcmp         # -- Begin function __muvm_intrinsic_strcmp
	.p2align	4
	.def	__muvm_intrinsic_strcmp; .scl 2; .type 32; .endef
__muvm_intrinsic_strcmp:                # @__muvm_intrinsic_strcmp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB13_120:
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.1:
.LBB13_121:
	movzbl	(%r8), %ecx
	movzbl	(%r9), %eax
	cmpl	%eax, %ecx
	jne	.LBB13_122
	testl	%ecx, %ecx
	jne	.LBB13_123
# %bb.4:
.LBB13_124:
	xorl	%eax, %eax
	retq
# %bb.2:
.LBB13_122:
	movzbl	%cl, %ecx
	movzbl	%al, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	retq
# %bb.3:
.LBB13_123:
	leaq	1(%r8), %rax
	leaq	1(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB13_121
.Lfunc_end13:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	subq	$40, %rsp
# %bb.0:
.LBB16_17:
	leaq	-40(%rbp), %rbx
	leaq	-56(%rbp), %r12
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	$65, %rdx
	movq	$8, %r8
	call	__muvm_intrinsic_memset
	addq	$32, %rsp
	subq	$32, %rsp
	movq	%r12, %rcx
	movq	%rbx, %rdx
	movq	$8, %r8
	call	__muvm_intrinsic_memcpy
	addq	$32, %rsp
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	%r12, %rdx
	movq	$8, %r8
	call	__muvm_intrinsic_memcmp
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%edi, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %r13d
	leaq	-36(%rbp), %rdi
	movb	$66, (%rdi)
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	%r12, %rdx
	movq	$8, %r8
	call	__muvm_intrinsic_memcmp
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%edi, %edi
	setne	%dil
	movzbl	%dil, %edi
	leal	(%r13,%rdi,1), %esi
	movl	%esi, %eax
	leaq	-24(%rbp), %rsp
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end16:
                                        # -- End function



