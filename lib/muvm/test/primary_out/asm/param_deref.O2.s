	.att_syntax
	.file "muvm"

	.text
	.globl	sum                             # -- Begin function sum
	.p2align	4
	.type	sum,@function
sum:                                    # @sum
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_4:
	movq	(%rsi), %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_5:
	cmpq	%rdi, %r8
	jl	.LBB1_6
# %bb.3:
.LBB1_7:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB1_6:
	leaq	(%r9,%rsi,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB1_5
.Lfunc_end1:
	.size	sum, .Lfunc_end1-sum
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sumnd                           # -- Begin function sumnd
	.p2align	4
	.type	sumnd,@function
sumnd:                                  # @sumnd
	.cfi_startproc
# %bb.0:
.LBB20_23:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB20_24:
	cmpq	%rsi, %r8
	jl	.LBB20_25
# %bb.3:
.LBB20_26:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB20_25:
	movq	(%rdi), %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB20_24
.Lfunc_end20:
	.size	sumnd, .Lfunc_end20-sumnd
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

