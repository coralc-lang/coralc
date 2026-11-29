	.att_syntax
	.file "muvm"

	.text
	.globl	rot                             # -- Begin function rot
	.p2align	4
	.type	rot,@function
rot:                                    # @rot
	.cfi_startproc
	movl	%edi, %esi
# %bb.0:
.LBB1_3:
	xorl	%r8d, %r8d
	movl	$10, %r9d
	movl	$20, %edi
# %bb.1:
.LBB1_4:
	cmpl	%esi, %r8d
	jl	.LBB1_5
# %bb.3:
.LBB1_6:
	imull	$100, %r9d
	leal	(%r9,%rdi,1), %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_5:
	leal	1(%r8), %r9d
	movl	%r9d, %r8d
	movl	%edi, %r10d
	movl	%r9d, %r11d
	movl	%r10d, %r9d
	movl	%r11d, %edi
	jmp	.LBB1_4
.Lfunc_end1:
	.size	rot, .Lfunc_end1-rot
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
.LBB23_24:
	xorl	%edi, %edi
	call	rot
	movl	%eax, %edi
	cmpl	$1020, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %ebx
	movq	$1, %rdi
	call	rot
	movl	%eax, %edi
	cmpl	$2010, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %r12d
	movq	$2, %rdi
	call	rot
	movl	%eax, %edi
	cmpl	$1020, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%ebx, %esi
	addl	%r12d, %esi
	addl	%edi, %esi
	cmpl	$3, %esi
	sete	%dil
	movzbl	%dil, %edi
	xorl	%eax, %eax
	subl	%edi, %eax
	addq	$8, %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end23:
	.size	main, .Lfunc_end23-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

