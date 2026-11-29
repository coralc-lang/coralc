	.text
	.globl	readcfg                         # -- Begin function readcfg
	.p2align	4
	.def	readcfg; .scl 2; .type 32; .endef
readcfg:                                # @readcfg
# %bb.0:
.LBB23_24:
	leaq	cfg(%rip), %r11
	leaq	8(%r11), %rdi
	movq	(%rdi), %rdi
	addq	$3, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end23:
                                        # -- End function


	.text
	.globl	readstr                         # -- Begin function readstr
	.p2align	4
	.def	readstr; .scl 2; .type 32; .endef
readstr:                                # @readstr
# %bb.0:
.LBB33_34:
	xorl	%eax, %eax
	retq
.Lfunc_end33:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
# %bb.0:
.LBB38_39:
	movq	$9, counter(%rip)
	xorl	%eax, %eax
	retq
.Lfunc_end38:
                                        # -- End function


	.section	.rdata, "dr"
msg:
	.asciz "hello primary backend"

	.section	.data, "aw"
	.p2align	3, 0x0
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


