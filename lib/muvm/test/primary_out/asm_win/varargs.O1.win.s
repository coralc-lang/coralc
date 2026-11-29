	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	subq	$8, %rsp
# %bb.0:
.LBB4_5:
	subq	$32, %rsp
	leaq	fmt(%rip), %rcx
	movq	$42, %rdx
	movq	$7, %r8
	movb	$0, %al
	call	printf
	addq	$32, %rsp
	movl	%eax, %edi
	xorl	%eax, %eax
	addq	$8, %rsp
	retq
.Lfunc_end4:
                                        # -- End function


	.section	.rdata, "dr"
fmt:
	.asciz "got %d and %d\n"


