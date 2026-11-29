	.att_syntax
	.file "muvm"

	.text
	.globl	__muvm_intrinsic_memcpy         # -- Begin function __muvm_intrinsic_memcpy
	.p2align	4
	.type	__muvm_intrinsic_memcpy,@function
__muvm_intrinsic_memcpy:                # @__muvm_intrinsic_memcpy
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
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$56, %rsp
	movq	%rdi, %r9
	movq	%rsi, %rcx
	movq	%rdx, %rdi
# %bb.0:
.LBB1_69:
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
.LBB1_70:
	movq	-48(%rbp), %r10
	cmpq	%rsi, %r10
	jae	.Lphi1_80_f
	jmp	.LBB1_71
.Lphi1_80_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	movq	%rdx, %rcx
# %bb.3:
.LBB1_72:
	cmpq	%rdi, %rsi
	jb	.LBB1_73
# %bb.5:
.LBB1_74:
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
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
# %bb.2:
.LBB1_71:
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
	jmp	.LBB1_70
# %bb.4:
.LBB1_73:
	leaq	1(%rsi), %rbx
	movzbl	(%rcx), %esi
	movb	%sil, (%r9)
	leaq	1(%r9), %r12
	leaq	1(%rcx), %r13
	movq	%rbx, %rsi
	movq	%r12, %r9
	movq	%r13, %rcx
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
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$8, %rsp
	movq	%rdi, %rax
	movl	%esi, %edi
	movq	%rdx, %rsi
# %bb.0:
.LBB5_38:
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
.LBB5_39:
	cmpq	%r8, %r13
	jae	.Lphi5_55_f
	jmp	.LBB5_40
.Lphi5_55_f:
	movq	%r9, %r8
	movq	%rcx, %rax
# %bb.3:
.LBB5_41:
	cmpq	%rsi, %r8
	jb	.LBB5_42
# %bb.5:
.LBB5_43:
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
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
# %bb.2:
.LBB5_40:
	leaq	1(%r13), %r14
	movq	%r12, (%r15)
	leaq	8(%r15), %r10
	movq	%r10, -48(%rbp)
	movq	%r14, %r13
	movq	-48(%rbp), %r15
	jmp	.LBB5_39
# %bb.4:
.LBB5_42:
	leaq	1(%r8), %rdx
	movb	%dil, (%rax)
	leaq	1(%rax), %rbx
	movq	%rdx, %r8
	movq	%rbx, %rax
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
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	pushq	%r14
	.cfi_offset %r14, -32
	.cfi_def_cfa_offset 40
	movq	%rdx, %r8
# %bb.0:
.LBB9_98:
	xorl	%ecx, %ecx
	movq	%rdi, %rbx
	movq	%rsi, %r9
# %bb.1:
.LBB9_99:
	cmpq	%r8, %rcx
	jb	.LBB9_100
# %bb.4:
.LBB9_103:
	xorl	%eax, %eax
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB9_100:
	movzbl	(%rbx), %r14d
	movzbl	(%r9), %eax
	leaq	1(%rcx), %rdx
	leaq	1(%rbx), %r12
	leaq	1(%r9), %r13
	cmpl	%eax, %r14d
	je	.Lphi9_113_f
	jmp	.LBB9_101
.Lphi9_113_f:
	movq	%rdx, %rcx
	movq	%r12, %rbx
	movq	%r13, %r9
	jmp	.LBB9_99
# %bb.3:
.LBB9_101:
	movzbl	%r14b, %r14d
	movzbl	%al, %eax
	subl	%eax, %r14d
	movl	%r14d, %eax
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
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

