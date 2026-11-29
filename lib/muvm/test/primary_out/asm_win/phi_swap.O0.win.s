	.text
	.globl	rot                             # -- Begin function rot
	.p2align	4
	.def	rot; .scl 2; .type 32; .endef
rot:                                    # @rot
	movl	%ecx, %esi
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
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbx
	pushq	%r12
	subq	$8, %rsp
# %bb.0:
.LBB23_24:
	subq	$32, %rsp
	xorl	%ecx, %ecx
	call	rot
	addq	$32, %rsp
	movl	%eax, %edi
	cmpl	$1020, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %ebx
	subq	$32, %rsp
	movq	$1, %rcx
	call	rot
	addq	$32, %rsp
	movl	%eax, %edi
	cmpl	$2010, %edi
	sete	%dil
	movzbl	%dil, %edi
	movl	%edi, %r12d
	subq	$32, %rsp
	movq	$2, %rcx
	call	rot
	addq	$32, %rsp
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
	xorl	%esi, %esi
	subl	%edi, %esi
	movl	%esi, %eax
	addq	$8, %rsp
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end23:
                                        # -- End function



