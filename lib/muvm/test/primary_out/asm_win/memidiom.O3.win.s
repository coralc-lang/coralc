	.text
	.globl	fill8                           # -- Begin function fill8
	.p2align	4
	.def	fill8; .scl 2; .type 32; .endef
fill8:                                  # @fill8
	subq	$8, %rsp
	movq	%rcx, %rdi
	movl	%edx, %esi
# %bb.0:
.LBB1_5:
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	addq	$32, %rsp
	addq	$8, %rsp
	jmp	__muvm_intrinsic_memset
	addq	$8, %rsp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	copy8                           # -- Begin function copy8
	.p2align	4
	.def	copy8; .scl 2; .type 32; .endef
copy8:                                  # @copy8
	subq	$8, %rsp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB21_25:
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	%rsi, %rdx
	addq	$32, %rsp
	addq	$8, %rsp
	jmp	__muvm_intrinsic_memcpy
	addq	$8, %rsp
	retq
.Lfunc_end21:
                                        # -- End function


	.text
	.globl	memeq8                          # -- Begin function memeq8
	.p2align	4
	.def	memeq8; .scl 2; .type 32; .endef
memeq8:                                 # @memeq8
	subq	$8, %rsp
	movq	%rcx, %rsi
	movq	%r8, %r9
	movq	%rdx, %r8
# %bb.0:
.LBB40_44:
	subq	$32, %rsp
	movq	%rsi, %rcx
	movq	%r8, %rdx
	movq	%r9, %r8
	call	__muvm_intrinsic_memcmp
	addq	$32, %rsp
	movl	%eax, %edi
	testl	%edi, %edi
	je	.LBB40_48
# %bb.2:
.LBB40_49:
	xorl	%eax, %eax
	addq	$8, %rsp
	retq
# %bb.1:
.LBB40_48:
	movq	$1, %rax
	addq	$8, %rsp
	retq
.Lfunc_end40:
                                        # -- End function


	.text
	.globl	memeq64                         # -- Begin function memeq64
	.p2align	4
	.def	memeq64; .scl 2; .type 32; .endef
memeq64:                                # @memeq64
	subq	$8, %rsp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB64_68:
	movq	%r8, %rdx
	shl	$3, %rdx
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	%rdx, %r8
	movq	%rsi, %rdx
	call	__muvm_intrinsic_memcmp
	addq	$32, %rsp
	movl	%eax, %r8d
	testl	%r8d, %r8d
	je	.LBB64_72
# %bb.2:
.LBB64_73:
	xorl	%eax, %eax
	addq	$8, %rsp
	retq
# %bb.1:
.LBB64_72:
	movq	$1, %rax
	addq	$8, %rsp
	retq
.Lfunc_end64:
                                        # -- End function


	.text
	.globl	diffany                         # -- Begin function diffany
	.p2align	4
	.def	diffany; .scl 2; .type 32; .endef
diffany:                                # @diffany
	subq	$8, %rsp
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB88_92:
	movq	%r8, %rdx
	shl	$3, %rdx
	subq	$32, %rsp
	movq	%rdi, %rcx
	movq	%rdx, %r8
	movq	%rsi, %rdx
	call	__muvm_intrinsic_memcmp
	addq	$32, %rsp
	movl	%eax, %r9d
	testl	%r9d, %r9d
	setne	%r9b
	movzbl	%r9b, %r9d
	movl	%r9d, %eax
	addq	$8, %rsp
	retq
.Lfunc_end88:
                                        # -- End function


	.text
	.globl	popcnt                          # -- Begin function popcnt
	.p2align	4
	.def	popcnt; .scl 2; .type 32; .endef
popcnt:                                 # @popcnt
	movq	%rcx, %rdi
# %bb.0:
.LBB114_116:
	movq	%rdi, %rsi
	popcntq	%rsi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end114:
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
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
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
	subq	$56, %rsp
	movq	%rcx, %r9
	movq	%rdx, %rcx
	movq	%r8, %rdi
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
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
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
.LBB211_215:
	xorl	%ecx, %ecx
	movq	%rdi, %rbx
	movq	%rsi, %r9
# %bb.1:
.LBB211_216:
	cmpq	%r8, %rcx
	jb	.LBB211_217
# %bb.4:
.LBB211_220:
	xorl	%eax, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
# %bb.2:
.LBB211_217:
	movzbl	(%rbx), %r14d
	movzbl	(%r9), %eax
	leaq	1(%rcx), %rdx
	leaq	1(%rbx), %r12
	leaq	1(%r9), %r13
	cmpl	%eax, %r14d
	je	.Lphi211_231_f
	jmp	.LBB211_218
.Lphi211_231_f:
	movq	%rdx, %rcx
	movq	%r12, %rbx
	movq	%r13, %r9
	jmp	.LBB211_216
# %bb.3:
.LBB211_218:
	movzbl	%r14b, %r14d
	movzbl	%al, %eax
	subl	%eax, %r14d
	movl	%r14d, %eax
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end211:
                                        # -- End function



