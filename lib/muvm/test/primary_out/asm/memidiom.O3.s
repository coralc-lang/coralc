	.att_syntax
	.file "muvm"

	.text
	.globl	fill8                           # -- Begin function fill8
	.p2align	4
	.type	fill8,@function
fill8:                                  # @fill8
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdx, %r8
# %bb.0:
.LBB1_5:
	movq	%r8, %rdx
	addq	$8, %rsp
	jmp	__muvm_intrinsic_memset
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	fill8, .Lfunc_end1-fill8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	copy8                           # -- Begin function copy8
	.p2align	4
	.type	copy8,@function
copy8:                                  # @copy8
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdx, %r8
# %bb.0:
.LBB21_25:
	movq	%r8, %rdx
	addq	$8, %rsp
	jmp	__muvm_intrinsic_memcpy
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	copy8, .Lfunc_end21-copy8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	memeq8                          # -- Begin function memeq8
	.p2align	4
	.type	memeq8,@function
memeq8:                                 # @memeq8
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
.LBB40_44:
	xorl	%r9d, %r9d
	movq	%rdi, %rcx
	movq	%rsi, %rbx
# %bb.1:
.LBB40_45:
	cmpq	%r8, %r9
	jb	.LBB40_46
# %bb.3:
.LBB40_48:
	movq	$1, %rax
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
.LBB40_46:
	movzbl	(%rcx), %r13d
	movzbl	(%rbx), %r14d
	leaq	1(%r9), %rax
	leaq	1(%rcx), %rdx
	leaq	1(%rbx), %r12
	cmpl	%r14d, %r13d
	jne	.LBB40_49
	movq	%rax, %r9
	movq	%rdx, %rcx
	movq	%r12, %rbx
	jmp	.LBB40_45
# %bb.4:
.LBB40_49:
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
.Lfunc_end40:
	.size	memeq8, .Lfunc_end40-memeq8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	memeq64                         # -- Begin function memeq64
	.p2align	4
	.type	memeq64,@function
memeq64:                                # @memeq64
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
.LBB64_68:
	xorl	%r9d, %r9d
	movq	%rdi, %rcx
	movq	%rsi, %rbx
# %bb.1:
.LBB64_69:
	cmpq	%r8, %r9
	jb	.LBB64_70
# %bb.3:
.LBB64_72:
	movq	$1, %rax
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
.LBB64_70:
	movq	(%rcx), %r13
	movq	(%rbx), %r14
	leaq	1(%r9), %rax
	leaq	8(%rcx), %rdx
	leaq	8(%rbx), %r12
	cmpq	%r14, %r13
	jne	.LBB64_73
	movq	%rax, %r9
	movq	%rdx, %rcx
	movq	%r12, %rbx
	jmp	.LBB64_69
# %bb.4:
.LBB64_73:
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
.Lfunc_end64:
	.size	memeq64, .Lfunc_end64-memeq64
	.cfi_endproc
                                        # -- End function


	.text
	.globl	diffany                         # -- Begin function diffany
	.p2align	4
	.type	diffany,@function
diffany:                                # @diffany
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
.LBB88_92:
	xorl	%r9d, %r9d
	xorl	%edx, %edx
	movq	%rdi, %rax
	movq	%rsi, %rcx
# %bb.1:
.LBB88_93:
	cmpq	%r8, %r9
	jb	.LBB88_94
# %bb.3:
.LBB88_96:
	testq	%rdx, %rdx
	setne	%dl
	movzbl	%dl, %edx
	movl	%edx, %eax
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB88_94:
	movq	(%rax), %r12
	movq	(%rcx), %rbx
	xorq	%rbx, %r12
	movq	%rdx, %rbx
	orq	%r12, %rbx
	leaq	1(%r9), %rdx
	leaq	8(%rax), %r12
	leaq	8(%rcx), %r13
	movq	%rdx, %r9
	movq	%rbx, %rdx
	movq	%r12, %rax
	movq	%r13, %rcx
	jmp	.LBB88_93
.Lfunc_end88:
	.size	diffany, .Lfunc_end88-diffany
	.cfi_endproc
                                        # -- End function


	.text
	.globl	popcnt                          # -- Begin function popcnt
	.p2align	4
	.type	popcnt,@function
popcnt:                                 # @popcnt
	.cfi_startproc
# %bb.0:
.LBB114_116:
	movq	%rdi, %rsi
	xorl	%r8d, %r8d
# %bb.1:
.LBB114_117:
	testq	%rsi, %rsi
	jne	.LBB114_118
# %bb.3:
.LBB114_120:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB114_118:
	movq	%rsi, %rax
	andq	$1, %rax
	leaq	(%r8,%rax,1), %r9
	movq	%rsi, %r8
	shr	$1, %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB114_117
.Lfunc_end114:
	.size	popcnt, .Lfunc_end114-popcnt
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
.LBB136_140:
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
.LBB136_141:
	cmpq	%r8, %r13
	jae	.Lphi136_156_f
	jmp	.LBB136_142
.Lphi136_156_f:
	movq	%r9, %r8
	movq	%rcx, %rax
# %bb.3:
.LBB136_143:
	cmpq	%rsi, %r8
	jb	.LBB136_144
# %bb.5:
.LBB136_145:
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
.LBB136_142:
	leaq	1(%r13), %r14
	movq	%r12, (%r15)
	leaq	8(%r15), %r10
	movq	%r10, -48(%rbp)
	movq	%r14, %r13
	movq	-48(%rbp), %r15
	jmp	.LBB136_141
# %bb.4:
.LBB136_144:
	leaq	1(%r8), %rdx
	movb	%dil, (%rax)
	leaq	1(%rax), %rbx
	movq	%rdx, %r8
	movq	%rbx, %rax
	jmp	.LBB136_143
.Lfunc_end136:
	.size	__muvm_intrinsic_memset, .Lfunc_end136-__muvm_intrinsic_memset
	.cfi_endproc
                                        # -- End function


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
.LBB175_179:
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
.LBB175_180:
	movq	-48(%rbp), %r10
	cmpq	%rsi, %r10
	jae	.Lphi175_190_f
	jmp	.LBB175_181
.Lphi175_190_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	movq	%rdx, %rcx
# %bb.3:
.LBB175_182:
	cmpq	%rdi, %rsi
	jb	.LBB175_183
# %bb.5:
.LBB175_184:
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
.LBB175_181:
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
	jmp	.LBB175_180
# %bb.4:
.LBB175_183:
	leaq	1(%rsi), %rbx
	movzbl	(%rcx), %esi
	movb	%sil, (%r9)
	leaq	1(%r9), %r12
	leaq	1(%rcx), %r13
	movq	%rbx, %rsi
	movq	%r12, %r9
	movq	%r13, %rcx
	jmp	.LBB175_182
.Lfunc_end175:
	.size	__muvm_intrinsic_memcpy, .Lfunc_end175-__muvm_intrinsic_memcpy
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

