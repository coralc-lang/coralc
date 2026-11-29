	.att_syntax
	.file "muvm"

	.text
	.globl	__muvm_intrinsic_memcpy         # -- Begin function __muvm_intrinsic_memcpy
	.p2align	4
	.type	__muvm_intrinsic_memcpy,@function
__muvm_intrinsic_memcpy:                # @__muvm_intrinsic_memcpy
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	.cfi_def_cfa_offset 32
	movq	%rdx, %r8
# %bb.0:
.LBB1_69:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	$8, %r10
	divq	%r10
	movq	%rax, %r9
	imulq	$8, %r9, %rax
	xorl	%edx, %edx
# %bb.1:
.LBB1_70:
	cmpq	%r9, %rdx
	jae	.Lphi1_80_f
	jmp	.LBB1_71
.Lphi1_80_f:
	movq	%rax, %r9
# %bb.3:
.LBB1_72:
	cmpq	%r8, %r9
	jb	.LBB1_73
# %bb.5:
.LBB1_74:
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_71:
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
	jmp	.LBB1_70
# %bb.4:
.LBB1_73:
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
	jmp	.LBB1_72
.Lfunc_end1:
	.size	__muvm_intrinsic_memcpy, .Lfunc_end1-__muvm_intrinsic_memcpy
	.cfi_endproc
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memset         # -- Begin function __muvm_intrinsic_memset
	.p2align	4
	.type	__muvm_intrinsic_memset,@function
__muvm_intrinsic_memset:                # @__muvm_intrinsic_memset
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	.cfi_def_cfa_offset 32
	movq	%rdx, %r8
# %bb.0:
.LBB5_38:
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
.LBB5_39:
	cmpq	%r9, %rbx
	jae	.Lphi5_55_f
	jmp	.LBB5_40
.Lphi5_55_f:
	movq	%rax, %r9
# %bb.3:
.LBB5_41:
	cmpq	%r8, %r9
	jb	.LBB5_42
# %bb.5:
.LBB5_43:
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB5_40:
	leaq	1(%rbx), %r12
	imulq	$8, %rbx
	movq	%rdi, %r13
	movq	%rbx, %r11
	addq	%r11, %r13
	movq	%rdx, (%r13)
	movq	%r12, %rbx
	jmp	.LBB5_39
# %bb.4:
.LBB5_42:
	leaq	1(%r9), %rcx
	movq	%rdi, %rdx
	movq	%r9, %r11
	addq	%r11, %rdx
	movb	%sil, (%rdx)
	movq	%rcx, %r9
	jmp	.LBB5_41
.Lfunc_end5:
	.size	__muvm_intrinsic_memset, .Lfunc_end5-__muvm_intrinsic_memset
	.cfi_endproc
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_memcmp         # -- Begin function __muvm_intrinsic_memcmp
	.p2align	4
	.type	__muvm_intrinsic_memcmp,@function
__muvm_intrinsic_memcmp:                # @__muvm_intrinsic_memcmp
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB9_98:
	xorl	%r9d, %r9d
# %bb.1:
.LBB9_99:
	cmpq	%r8, %r9
	jb	.LBB9_100
# %bb.5:
.LBB9_103:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB9_100:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movzbl	(%rax), %eax
	movzbl	(%rcx), %ecx
	cmpl	%ecx, %eax
	jne	.LBB9_101
# %bb.4:
.LBB9_102:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB9_99
# %bb.3:
.LBB9_101:
	movzbl	%al, %eax
	movzbl	%cl, %ecx
	subl	%ecx, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end9:
	.size	__muvm_intrinsic_memcmp, .Lfunc_end9-__muvm_intrinsic_memcmp
	.cfi_endproc
                                        # -- End function


	.text
	.globl	__muvm_intrinsic_strcmp         # -- Begin function __muvm_intrinsic_strcmp
	.p2align	4
	.type	__muvm_intrinsic_strcmp,@function
__muvm_intrinsic_strcmp:                # @__muvm_intrinsic_strcmp
	.cfi_startproc
# %bb.0:
.LBB13_121:
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.1:
.LBB13_122:
	movzbl	(%r8), %ecx
	movzbl	(%r9), %eax
	cmpl	%eax, %ecx
	jne	.LBB13_123
	testl	%ecx, %ecx
	jne	.LBB13_124
# %bb.4:
.LBB13_125:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB13_123:
	movzbl	%cl, %ecx
	movzbl	%al, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB13_124:
	leaq	1(%r8), %rax
	leaq	1(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB13_122
.Lfunc_end13:
	.size	__muvm_intrinsic_strcmp, .Lfunc_end13-__muvm_intrinsic_strcmp
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	subq	$40, %rsp
# %bb.0:
.LBB16_17:
	leaq	-40(%rbp), %rbx
	leaq	-56(%rbp), %r12
	movq	%rbx, %rdi
	movq	$65, %rsi
	movq	$8, %rdx
	call	__muvm_intrinsic_memset
	movq	%r12, %rdi
	movq	%rbx, %rsi
	movq	$8, %rdx
	call	__muvm_intrinsic_memcpy
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	$8, %rdx
	call	__muvm_intrinsic_memcmp
	movl	%eax, %edi
	testl	%edi, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %r13d
	leaq	-36(%rbp), %rdi
	movb	$66, (%rdi)
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	$8, %rdx
	call	__muvm_intrinsic_memcmp
	movl	%eax, %edi
	testl	%edi, %edi
	setne	%dil
	movzbl	%dil, %edi
	leal	(%r13,%rdi,1), %eax
	leaq	-24(%rbp), %rsp
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end16:
	.size	main, .Lfunc_end16-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

