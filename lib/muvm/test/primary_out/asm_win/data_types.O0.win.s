	.text
	.globl	readcfg                         # -- Begin function readcfg
	.p2align	4
	.def	readcfg; .scl 2; .type 32; .endef
readcfg:                                # @readcfg
# %bb.0:
.LBB21_22:
	leaq	cfg(%rip), %r11
	movq	%r11, %rdi
	movq	(%rdi), %rsi
	leaq	cfg(%rip), %r11
	leaq	16(%r11), %rdi
	leaq	cfg+8(%rip), %r11
	movq	(%r11), %r8
	movl	(%rdi), %edi
	leaq	cfg(%rip), %r11
	leaq	32(%r11), %r9
	movl	(%r9), %r9d
	addq	%r8, %rsi
	addq	%r9, %rsi
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end21:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$16, %rsp
	movdqa	%xmm15, 0(%rsp)
# %bb.0:
.LBB38_39:
	leaq	u(%rip), %r11
	movq	%r11, %rdi
	movq	$77, (%rdi)
	leaq	u(%rip), %r11
	movq	%r11, %rdi
	movq	(%rdi), %rax
	movq	$9094988921128908188, %r10
	movq	%r10, %xmm15
	ucomisd	%xmm15, %xmm0
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movl	%edi, %ebx
	leaq	msg(%rip), %r11
	movq	%r11, %rsi
	leaq	msg(%rip), %r11
	leaq	1(%r11), %r8
	leaq	msg(%rip), %r11
	leaq	2(%r11), %r9
	leaq	msg(%rip), %r11
	leaq	3(%r11), %rdi
	movzbl	(%rsi), %esi
	movzbl	(%r8), %r8d
	movzbl	(%r9), %r9d
	movzbl	(%rdi), %edi
	movzbl	%sil, %esi
	movzbl	%r8b, %r8d
	movzbl	%r9b, %r9d
	movzbl	%dil, %edi
	addl	%r8d, %esi
	addl	%r9d, %esi
	leal	(%rsi,%rdi,1), %r12d
	movq	$9, counter(%rip)
	movq	counter(%rip), %r13
	movl	color(%rip), %r14d
	leaq	arr(%rip), %r11
	leaq	24(%r11), %rdi
	movq	(%rdi), %r15
	subq	$32, %rsp
	call	readcfg
	addq	$32, %rsp
	movq	%rax, %rdi
	leal	(%r13,%r14,1), %esi
	addl	%r15d, %esi
	addl	%ebx, %esi
	addl	%r12d, %esi
	addl	%edi, %esi
	movl	%esi, %eax
	movdqa	0(%rsp), %xmm15
	addq	$16, %rsp
	popq	%r15
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end38:
                                        # -- End function


	.section	.rdata, "dr"
msg:
	.asciz "data"

	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	cfg
cfg:
	.quad 40
	.quad 2
	.long 1
	.zero 4
	.long 1
	.long 2
	.long 3
	.zero 4
	.quad 0

	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	arr
arr:
	.quad 1
	.quad 2
	.quad 3
	.quad 4

	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	counter
counter:
	.quad 5

	.section	.data, "aw"
	.p2align	2, 0x0
	.globl	color
color:
	.long 2

	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	u
u:
	.zero 8


