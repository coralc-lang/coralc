	.att_syntax
	.file "muvm"

	.text
	.globl	readcfg                         # -- Begin function readcfg
	.p2align	4
	.type	readcfg,@function
readcfg:                                # @readcfg
	.cfi_startproc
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
	leaq	(%rsi,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end21:
	.size	readcfg, .Lfunc_end21-readcfg
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	pushq	%r14
	.cfi_offset %r14, -32
	pushq	%r15
	.cfi_offset %r15, -40
	.cfi_def_cfa_offset 48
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
	call	readcfg
	movq	%rax, %rdi
	leal	(%r13,%r14,1), %esi
	addl	%r15d, %esi
	addl	%ebx, %esi
	addl	%r12d, %esi
	leal	(%rsi,%rdi,1), %eax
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
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end38:
	.size	main, .Lfunc_end38-main
	.cfi_endproc
                                        # -- End function


	.section	.rodata
msg:
	.asciz "data"

	.section	.data
	.p2align	3, 0x0
	.type	cfg,@object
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
	.size	cfg, .-cfg

	.section	.data
	.p2align	3, 0x0
	.type	arr,@object
	.globl	arr
arr:
	.quad 1
	.quad 2
	.quad 3
	.quad 4
	.size	arr, .-arr

	.section	.data
	.p2align	3, 0x0
	.type	counter,@object
	.globl	counter
counter:
	.quad 5
	.size	counter, .-counter

	.section	.data
	.p2align	2, 0x0
	.type	color,@object
	.globl	color
color:
	.long 2
	.size	color, .-color

	.section	.data
	.p2align	3, 0x0
	.type	u,@object
	.globl	u
u:
	.zero 8
	.size	u, .-u


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

