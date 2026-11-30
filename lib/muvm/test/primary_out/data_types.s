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
	movups	cfg(%rip), %xmm0
	movq	%xmm0, %rdi
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rsi
	movl	cfg+16(%rip), %r8d
	movl	cfg+32(%rip), %r9d
	addq	%rdi, %rsi
	addq	%rsi, %r9
	leaq	(%r8,%r9,1), %rax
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
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB38_39:
	movq	$77, u(%rip)
	movsd	u(%rip), %xmm0
	movq	$9094988921128908188, %r10
	movq	%r10, %xmm15
	ucomisd	%xmm15, %xmm0
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movzbl	msg(%rip), %esi
	movzbl	msg+1(%rip), %r8d
	movzbl	msg+2(%rip), %r9d
	movzbl	msg+3(%rip), %eax
	movl	%esi, %ecx
	movzbl	%cl, %ecx
	movzbl	%r8b, %r8d
	movzbl	%r9b, %r9d
	movl	%eax, %esi
	movzbl	%sil, %esi
	addl	%r8d, %ecx
	addl	%ecx, %r9d
	addl	%r9d, %esi
	movq	$9, counter(%rip)
	movl	color(%rip), %r8d
	movq	arr+24(%rip), %r9
	movups	cfg(%rip), %xmm0
	movq	%xmm0, %rax
	pshufd	$0x4E, %xmm0, %xmm15
	movq	%xmm15, %rcx
	movl	cfg+16(%rip), %edx
	movl	cfg+32(%rip), %ebx
	addq	%rax, %rcx
	addq	%rcx, %rbx
	leaq	(%rdx,%rbx,1), %rax
	addl	$9, %r8d
	addl	%r8d, %r9d
	addl	%r9d, %edi
	addl	%edi, %esi
	addl	%esi, %eax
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

