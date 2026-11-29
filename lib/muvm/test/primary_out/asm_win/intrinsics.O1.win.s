	.text
	.globl	__muvm_intrinsic_memcpy         # -- Begin function __muvm_intrinsic_memcpy
	.p2align	4
	.def	__muvm_intrinsic_memcpy; .scl 2; .type 32; .endef
__muvm_intrinsic_memcpy:                # @__muvm_intrinsic_memcpy
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB1_68:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	$8, %r10
	divq	%r10
	movq	%rax, %r9
	imulq	$8, %r9, %rax
	xorl	%edx, %edx
# %bb.1:
.LBB1_69:
	cmpq	%r9, %rdx
	jae	.Lphi1_79_f
	jmp	.LBB1_70
.Lphi1_79_f:
	movq	%rax, %r9
# %bb.3:
.LBB1_71:
	cmpq	%r8, %r9
	jb	.LBB1_72
# %bb.5:
.LBB1_73:
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB1_70:
	leaq	1(%rdx), %rbx
	imulq	$8, %rdx, %r12
	movq	%rdi, %rdx
	movq	%r12, %r11
	addq	%r11, %rdx
	movq	%rsi, %r13
	movq	%r12, %r11
	addq	%r11, %r13
	movq	(%r13), %r13
	movq	%r13, (%rdx)
	movq	%rbx, %rdx
	jmp	.LBB1_69
# %bb.4:
.LBB1_72:
	leaq	1(%r9), %rcx
	movq	%rdi, %rdx
	movq	%r9, %r11
	addq	%r11, %rdx
	movq	%rsi, %rbx
	movq	%r9, %r11
	addq	%r11, %rbx
	movzbl	(%rbx), %ebx
	movb	%bl, (%rdx)
	movq	%rcx, %r9
	jmp	.LBB1_71
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memset         # -- Begin function __muvm_intrinsic_memset
	.p2align	4
	.def	__muvm_intrinsic_memset; .scl 2; .type 32; .endef
__muvm_intrinsic_memset:                # @__muvm_intrinsic_memset
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB5_37:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	$8, %r10
	divq	%r10
	movq	%rax, %r9
	imulq	$8, %r9, %rax
	movl	%esi, %edx
	movzbl	%dl, %edx
	movabsq	$72340172838076673, %r11
	imulq	%r11, %rdx
	xorl	%ebx, %ebx
# %bb.1:
.LBB5_38:
	cmpq	%r9, %rbx
	jae	.Lphi5_54_f
	jmp	.LBB5_39
.Lphi5_54_f:
	movq	%rax, %r9
# %bb.3:
.LBB5_40:
	cmpq	%r8, %r9
	jb	.LBB5_41
# %bb.5:
.LBB5_42:
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB5_39:
	leaq	1(%rbx), %r12
	imulq	$8, %rbx
	movq	%rdi, %r13
	movq	%rbx, %r11
	addq	%r11, %r13
	movq	%rdx, (%r13)
	movq	%r12, %rbx
	jmp	.LBB5_38
# %bb.4:
.LBB5_41:
	leaq	1(%r9), %rcx
	movq	%rdi, %rdx
	movq	%r9, %r11
	addq	%r11, %rdx
	movb	%sil, (%rdx)
	movq	%rcx, %r9
	jmp	.LBB5_40
.Lfunc_end5:
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memcmp         # -- Begin function __muvm_intrinsic_memcmp
	.p2align	4
	.def	__muvm_intrinsic_memcmp; .scl 2; .type 32; .endef
__muvm_intrinsic_memcmp:                # @__muvm_intrinsic_memcmp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB9_97:
	xorl	%r9d, %r9d
# %bb.1:
.LBB9_98:
	cmpq	%r8, %r9
	jb	.LBB9_99
# %bb.5:
.LBB9_102:
	xorl	%eax, %eax
	retq
# %bb.2:
.LBB9_99:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movzbl	(%rax), %eax
	movzbl	(%rcx), %ecx
	cmpl	%ecx, %eax
	jne	.LBB9_100
# %bb.4:
.LBB9_101:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB9_98
# %bb.3:
.LBB9_100:
	movzbl	%al, %eax
	movzbl	%cl, %ecx
	subl	%ecx, %eax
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



