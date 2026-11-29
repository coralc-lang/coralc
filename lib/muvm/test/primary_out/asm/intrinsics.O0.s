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
	subq	$8, %rsp
	movq	%rdx, %r8
# %bb.0:
.LBB1_83:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	$8, %r10
	divq	%r10
	movq	%rax, %r9
	movq	%r8, %rdx
	shr	$4, %rdx
	leaq	(%rdx,%rdx,1), %rbx
	imulq	$8, %r9, %rax
	xorl	%r13d, %r13d
# %bb.1:
.LBB1_84:
	cmpq	%rdx, %r13
	jb	.LBB1_85
# %bb.3:
.LBB1_86:
	cmpq	%r9, %rdx
	jae	.Lphi1_108_f
	jmp	.LBB1_87
.Lphi1_108_f:
	movq	%rax, %r9
# %bb.5:
.LBB1_88:
	cmpq	%r8, %r9
	jb	.LBB1_89
# %bb.7:
.LBB1_90:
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
.LBB1_85:
	leaq	1(%r13), %r14
	imulq	$16, %r13
	movq	%rdi, %r15
	movq	%r13, %r11
	addq	%r11, %r15
	movq	%rsi, %r10
	movq	%r13, %r11
	addq	%r11, %r10
	movq	%r10, -48(%rbp)
	movq	-48(%rbp), %r11
	movups	(%r11), %xmm0
	movups	%xmm0, (%r15)
	movq	%r14, %r13
	jmp	.LBB1_84
# %bb.4:
.LBB1_87:
	leaq	1(%rdx), %r12
	imulq	$8, %rdx, %r13
	movq	%rdi, %rdx
	movq	%r13, %r11
	addq	%r11, %rdx
	movq	%rsi, %r14
	movq	%r13, %r11
	addq	%r11, %r14
	movq	(%r14), %r14
	movq	%r14, (%rdx)
	movq	%r12, %rdx
	jmp	.LBB1_86
# %bb.6:
.LBB1_89:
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
	jmp	.LBB1_88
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
	movq	%rdx, %r8
# %bb.0:
.LBB5_37:
	movq	%r8, %rax
	xorq	%rdx, %rdx
	movq	$8, %r10
	divq	%r10
	movq	%rax, %r9
	movq	%r8, %rdx
	shr	$4, %rdx
	leaq	(%rdx,%rdx,1), %rbx
	imulq	$8, %r9, %rax
	movl	%esi, %r12d
	movzbl	%r12b, %r12d
	movabsq	$72340172838076673, %r11
	imulq	%r11, %r12
	movq	%r12, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	xorl	%r14d, %r14d
# %bb.1:
.LBB5_38:
	cmpq	%rdx, %r14
	jb	.LBB5_39
# %bb.3:
.LBB5_40:
	cmpq	%r9, %rdx
	jae	.Lphi5_69_f
	jmp	.LBB5_41
.Lphi5_69_f:
	movq	%rax, %r9
# %bb.5:
.LBB5_42:
	cmpq	%r8, %r9
	jb	.LBB5_43
# %bb.7:
.LBB5_44:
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
.LBB5_39:
	leaq	1(%r14), %r15
	imulq	$16, %r14
	movq	%rdi, %r10
	movq	%r14, %r11
	addq	%r11, %r10
	movq	%r10, -48(%rbp)
	movq	-48(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	%r15, %r14
	jmp	.LBB5_38
# %bb.4:
.LBB5_41:
	leaq	1(%rdx), %r13
	imulq	$8, %rdx
	movq	%rdi, %r14
	movq	%rdx, %r11
	addq	%r11, %r14
	movq	%r12, (%r14)
	movq	%r13, %rdx
	jmp	.LBB5_40
# %bb.6:
.LBB5_43:
	leaq	1(%r9), %rcx
	movq	%rdi, %rdx
	movq	%r9, %r11
	addq	%r11, %rdx
	movb	%sil, (%rdx)
	movq	%rcx, %r9
	jmp	.LBB5_42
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
.LBB9_126:
	xorl	%r9d, %r9d
# %bb.1:
.LBB9_127:
	cmpq	%r8, %r9
	jb	.LBB9_128
# %bb.5:
.LBB9_131:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB9_128:
	movq	%rdi, %rax
	movq	%r9, %r11
	addq	%r11, %rax
	movq	%rsi, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	movzbl	(%rax), %eax
	movzbl	(%rcx), %ecx
	cmpl	%ecx, %eax
	jne	.LBB9_129
# %bb.4:
.LBB9_130:
	leaq	1(%r9), %rax
	movq	%rax, %r9
	jmp	.LBB9_127
# %bb.3:
.LBB9_129:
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
.LBB13_149:
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.1:
.LBB13_150:
	movzbl	(%r8), %ecx
	movzbl	(%r9), %eax
	cmpl	%eax, %ecx
	jne	.LBB13_151
	testl	%ecx, %ecx
	jne	.LBB13_152
# %bb.4:
.LBB13_153:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB13_151:
	movzbl	%cl, %ecx
	movzbl	%al, %eax
	subl	%eax, %ecx
	movl	%ecx, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB13_152:
	leaq	1(%r8), %rax
	leaq	1(%r9), %rcx
	movq	%rax, %r8
	movq	%rcx, %r9
	jmp	.LBB13_150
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

