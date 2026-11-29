	.att_syntax
	.file "muvm"

	.text
	.globl	classify                        # -- Begin function classify
	.p2align	4
	.type	classify,@function
classify:                               # @classify
	.cfi_startproc
	movq	%rsi, %r9
# %bb.0:
.LBB1_4:
	movq	%rdi, %rax
	xorq	%rdx, %rdx
	movq	$3, %r10
	divq	%r10
	movq	%rdx, %rax
	testq	%rax, %rax
	je	.LBB1_5
# %bb.2:
.LBB1_6:
	cmpq	$1, %rax
	je	.LBB1_7
# %bb.5:
.LBB1_9:
	movq	%rdi, %rax
# %bb.4:
.LBB1_8:
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB1_5:
	leaq	(%rdi,%r9,1), %rsi
	movq	%rsi, %rax
	jmp	.LBB1_8
# %bb.3:
.LBB1_7:
	movq	%rdi, %r8
	subq	%r9, %r8
	movq	%r8, %rax
	jmp	.LBB1_8
.Lfunc_end1:
	.size	classify, .Lfunc_end1-classify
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
.LBB25_26:
	movq	$10, %rdi
	movq	$1, %rsi
	call	classify
	movq	%rax, %rbx
	movq	$11, %rdi
	movq	$1, %rsi
	call	classify
	movq	%rax, %r12
	movq	$12, %rdi
	movq	$1, %rsi
	call	classify
	movq	%rax, %rdi
	movq	%rbx, %rsi
	addq	%r12, %rsi
	addq	%rdi, %rsi
	movl	%esi, %eax
	addq	$8, %rsp
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end25:
	.size	main, .Lfunc_end25-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

