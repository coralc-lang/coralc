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
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rsi, %r8
	movq	%rdx, %r9
	movq	%rdi, %rsi
# %bb.0:
.LBB40_44:
	movq	%rsi, %rdi
	movq	%r8, %rsi
	movq	%r9, %rdx
	call	__muvm_intrinsic_memcmp
	movl	%eax, %edi
	testl	%edi, %edi
	je	.LBB40_48
# %bb.2:
.LBB40_49:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB40_48:
	movq	$1, %rax
	addq	$8, %rsp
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdx, %r8
# %bb.0:
.LBB64_68:
	movq	%r8, %rdx
	shl	$3, %rdx
	call	__muvm_intrinsic_memcmp
	movl	%eax, %r8d
	testl	%r8d, %r8d
	je	.LBB64_72
# %bb.2:
.LBB64_73:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB64_72:
	movq	$1, %rax
	addq	$8, %rsp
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdx, %r8
# %bb.0:
.LBB88_92:
	movq	%r8, %rdx
	shl	$3, %rdx
	call	__muvm_intrinsic_memcmp
	movl	%eax, %r9d
	testl	%r9d, %r9d
	setne	%r9b
	movzbl	%r9b, %r9d
	movl	%r9d, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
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
	movq	%rdi, %rax
	popcntq	%rax, %rax
	.cfi_def_cfa %rsp, 8
	retq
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
	subq	$56, %rsp
	movq	%rdi, %rax
	movl	%esi, %edi
	movq	%rdx, %rsi
# %bb.0:
.LBB136_140:
	movq	%rsi, %r8
	shr	$3, %r8
	movq	%rsi, %r12
	shr	$4, %r12
	movq	%r12, %r13
	shl	$1, %r13
	movq	%r8, %r9
	shl	$3, %r9
	movl	%edi, %ecx
	movzbl	%cl, %ecx
	movq	%rcx, %r14
	movabsq	$72340172838076673, %r11
	imulq	%r11, %r14
	movq	%r14, %r10
	movq	%r10, %xmm0
	punpcklqdq	%xmm0, %xmm0
	movq	%rax, %rcx
	movq	%r9, %r11
	addq	%r11, %rcx
	xorl	%r10d, %r10d
	movq	%r10, -48(%rbp)
	movq	%rax, %r10
	movq	%r10, -64(%rbp)
# %bb.1:
.LBB136_141:
	movq	-48(%rbp), %r10
	cmpq	%r12, %r10
	jb	.LBB136_142
# %bb.3:
.LBB136_143:
	cmpq	%r8, %r12
	jae	.Lphi136_172_f
	jmp	.LBB136_144
.Lphi136_172_f:
	movq	%r9, %r8
	movq	%rcx, %rax
# %bb.5:
.LBB136_145:
	cmpq	%rsi, %r8
	jb	.LBB136_146
# %bb.7:
.LBB136_147:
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
	movq	-48(%rbp), %r10
	addq	$1, %r10
	movq	%r10, -56(%rbp)
	movq	-64(%rbp), %r11
	movups	%xmm0, (%r11)
	movq	-64(%rbp), %r11
	leaq	16(%r11), %r10
	movq	%r10, -72(%rbp)
	movq	-56(%rbp), %r10
	movq	%r10, -48(%rbp)
	movq	-72(%rbp), %r10
	movq	%r10, -64(%rbp)
	jmp	.LBB136_141
# %bb.4:
.LBB136_144:
	leaq	1(%r12), %r15
	shl	$3, %r12
	movq	%rax, %r10
	movq	%r12, %r11
	addq	%r11, %r10
	movq	%r10, -88(%rbp)
	movq	-88(%rbp), %r11
	movq	%r14, (%r11)
	movq	%r15, %r12
	jmp	.LBB136_143
# %bb.6:
.LBB136_146:
	leaq	1(%r8), %rdx
	movb	%dil, (%rax)
	leaq	1(%rax), %rbx
	movq	%rdx, %r8
	movq	%rbx, %rax
	jmp	.LBB136_145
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
	subq	$104, %rsp
	movq	%rdi, %r9
	movq	%rsi, %rcx
	movq	%rdx, %rdi
# %bb.0:
.LBB191_195:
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
.LBB191_196:
	movq	-48(%rbp), %r10
	cmpq	%r14, %r10
	jb	.LBB191_197
# %bb.3:
.LBB191_198:
	cmpq	%rsi, %r14
	jae	.Lphi191_220_f
	jmp	.LBB191_199
.Lphi191_220_f:
	movq	%r8, %rsi
	movq	%rax, %r9
	movq	%rdx, %rcx
# %bb.5:
.LBB191_200:
	cmpq	%rdi, %rsi
	jb	.LBB191_201
# %bb.7:
.LBB191_202:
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
.LBB191_197:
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
	jmp	.LBB191_196
# %bb.4:
.LBB191_199:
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
	jmp	.LBB191_198
# %bb.6:
.LBB191_201:
	leaq	1(%rsi), %rbx
	movzbl	(%rcx), %esi
	movb	%sil, (%r9)
	leaq	1(%r9), %r12
	leaq	1(%rcx), %r13
	movq	%rbx, %rsi
	movq	%r12, %r9
	movq	%r13, %rcx
	jmp	.LBB191_200
.Lfunc_end191:
	.size	__muvm_intrinsic_memcpy, .Lfunc_end191-__muvm_intrinsic_memcpy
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
.LBB241_245:
	xorl	%ecx, %ecx
	movq	%rdi, %rbx
	movq	%rsi, %r9
# %bb.1:
.LBB241_246:
	cmpq	%r8, %rcx
	jb	.LBB241_247
# %bb.4:
.LBB241_250:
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
.LBB241_247:
	movzbl	(%rbx), %r14d
	movzbl	(%r9), %eax
	leaq	1(%rcx), %rdx
	leaq	1(%rbx), %r12
	leaq	1(%r9), %r13
	cmpl	%eax, %r14d
	je	.Lphi241_261_f
	jmp	.LBB241_248
.Lphi241_261_f:
	movq	%rdx, %rcx
	movq	%r12, %rbx
	movq	%r13, %r9
	jmp	.LBB241_246
# %bb.3:
.LBB241_248:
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
.Lfunc_end241:
	.size	__muvm_intrinsic_memcmp, .Lfunc_end241-__muvm_intrinsic_memcmp
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

