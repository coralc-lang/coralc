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
	movq	cfg(%rip), %rdi
	movq	cfg+8(%rip), %r8
	movl	cfg+16(%rip), %r9d
	movl	cfg+32(%rip), %eax
	movl	%eax, %esi
	leaq	(%rdi,%r8,1), %rax
	leaq	(%rsi,%rax,1), %rdi
	leaq	(%r9,%rdi,1), %rax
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
	.cfi_def_cfa_offset 24
# %bb.0:
.LBB38_39:
	movq	$77, u(%rip)
	movsd	u(%rip), %xmm7
	.pushsection	.rodata
.Lfp38_0:
	.quad 9094988921128908188
	.popsection
	movsd	.Lfp38_0(%rip), %xmm15
	ucomisd	%xmm15, %xmm7
	setb	%dil
	setnp	%r10b
	andb	%r10b, %dil
	movzbl	%dil, %edi
	movl	%edi, %esi
	movzbl	msg(%rip), %edi
	movzbl	msg+1(%rip), %r9d
	movzbl	msg+2(%rip), %eax
	movzbl	msg+3(%rip), %ecx
	movl	%edi, %r8d
	movzbl	%r8b, %r8d
	movl	%r9d, %edi
	movzbl	%dil, %edi
	movl	%eax, %r9d
	movzbl	%r9b, %r9d
	movl	%ecx, %eax
	movzbl	%al, %eax
	leal	(%r8,%rdi,1), %ecx
	leal	(%r9,%rcx,1), %edi
	leal	(%rax,%rdi,1), %r8d
	movq	$9, counter(%rip)
	movl	color(%rip), %edi
	movq	arr+24(%rip), %rax
	movq	cfg(%rip), %r9
	movq	cfg+8(%rip), %rdx
	movl	cfg+16(%rip), %ebx
	movl	cfg+32(%rip), %r12d
	movl	%r12d, %ecx
	leaq	(%r9,%rdx,1), %r12
	movq	%rcx, %r9
	addq	%r12, %r9
	leaq	(%rbx,%r9,1), %rcx
	leal	9(%rdi), %r9d
	leal	(%rax,%r9,1), %edi
	leal	(%rsi,%rdi,1), %r9d
	leal	(%r8,%r9,1), %edi
	leal	(%rcx,%rdi,1), %eax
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

