	.att_syntax
	.file "muvm"

	.text
	.globl	readcfg                         # -- Begin function readcfg
	.p2align	4
	.type	readcfg,@function
readcfg:                                # @readcfg
	.cfi_startproc
# %bb.0:
.LBB23_24:
	leaq	cfg+8(%rip), %r11
	movq	(%r11), %rdi
	leaq	cfg(%rip), %r11
	leaq	32(%r11), %rsi
	movl	(%rsi), %esi
	leaq	3(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end23:
	.size	readcfg, .Lfunc_end23-readcfg
	.cfi_endproc
                                        # -- End function


	.text
	.globl	readstr                         # -- Begin function readstr
	.p2align	4
	.type	readstr,@function
readstr:                                # @readstr
	.cfi_startproc
# %bb.0:
.LBB33_34:
	movzbl	msg(%rip), %edi
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end33:
	.size	readstr, .Lfunc_end33-readstr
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
# %bb.0:
.LBB38_39:
	movq	$9, counter(%rip)
	movq	counter(%rip), %rbx
	movl	color(%rip), %edi
	call	readcfg
	movq	%rax, %r12
	call	readstr
	movq	%rax, %rdi
	movq	%rbx, %rdi
	addq	%r12, %rdi
	xorl	%eax, %eax
	addq	$8, %rsp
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
	.asciz "hello primary backend"

	.section	.data
	.p2align	3, 0x0
	.type	cfg,@object
	.globl	cfg
cfg:
	.quad 42
	.quad 7
	.long 9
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

