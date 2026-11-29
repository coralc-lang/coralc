	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$192, %rsp
# %bb.0:
.LBB1_2:
	movl	$3, %r10d
	movd	%r10d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movl	$7, %r10d
	movd	%r10d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movaps	%xmm1, %xmm2
	paddd	%xmm0, %xmm2
	movaps	%xmm2, %xmm1
	pminud	%xmm0, %xmm1
	pextrd	$2, %xmm1, %edi
	movl	$30, %r10d
	movaps	%xmm1, %xmm2
	pinsrd	$2, %r10d, %xmm2
	pextrd	$2, %xmm2, %esi
	pshufd	$198, %xmm2, %xmm1
	pextrd	$1, %xmm1, %edi
	leal	(%rsi,%rdi,1), %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

