	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	movq	%rcx, %r9
# %bb.0:
.LBB1_3:
	movl	%r9d, %edi
	shl	$24, %edi
	andl	$4278190080, %edi
	movl	%r9d, %esi
	shl	$8, %esi
	andl	$16711680, %esi
	movl	%r9d, %r8d
	shr	$8, %r8d
	andl	$65280, %r8d
	shr	$24, %r9d
	andl	$255, %r9d
	orl	%esi, %edi
	orl	%r8d, %edi
	orl	%r9d, %edi
	movl	%edi, %eax
	retq
.Lfunc_end1:
                                        # -- End function



