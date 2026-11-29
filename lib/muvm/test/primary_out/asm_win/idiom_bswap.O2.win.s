	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %r8
# %bb.0:
.LBB1_3:
	movl	%r8d, %edi
	shl	$24, %edi
	andl	$4278190080, %edi
	movl	%r8d, %esi
	shl	$8, %esi
	andl	$16711680, %esi
	movl	%r8d, %r9d
	shr	$8, %r9d
	andl	$65280, %r9d
	shr	$24, %r8d
	andl	$255, %r8d
	orl	%esi, %edi
	orl	%edi, %r9d
	movl	%r8d, %edi
	orl	%r9d, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



