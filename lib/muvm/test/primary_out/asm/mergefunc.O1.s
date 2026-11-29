	.att_syntax
	.file "muvm"

	.text
	.globl	sq1                             # -- Begin function sq1
	.p2align	4
	.type	sq1,@function
sq1:                                    # @sq1
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movq	%rdi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sq1, .Lfunc_end1-sq1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sq2                             # -- Begin function sq2
	.p2align	4
	.type	sq2,@function
sq2:                                    # @sq2
	.cfi_startproc
# %bb.0:
.LBB6_8:
	movq	%rdi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end6:
	.size	sq2, .Lfunc_end6-sq2
	.cfi_endproc
                                        # -- End function


	.text
	.globl	cube1                           # -- Begin function cube1
	.p2align	4
	.type	cube1,@function
cube1:                                  # @cube1
	.cfi_startproc
# %bb.0:
.LBB11_13:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end11:
	.size	cube1, .Lfunc_end11-cube1
	.cfi_endproc
                                        # -- End function


	.text
	.globl	cube2                           # -- Begin function cube2
	.p2align	4
	.type	cube2,@function
cube2:                                  # @cube2
	.cfi_startproc
# %bb.0:
.LBB17_19:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end17:
	.size	cube2, .Lfunc_end17-cube2
	.cfi_endproc
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.type	use,@function
use:                                    # @use
	.cfi_startproc
	pushq	%rbx
	.cfi_offset %rbx, -8
	pushq	%r12
	.cfi_offset %r12, -16
	pushq	%r13
	.cfi_offset %r13, -24
	.cfi_def_cfa_offset 32
# %bb.0:
.LBB23_24:
	movq	$3, %rdi
	call	sq1
	movq	%rax, %rbx
	movq	$3, %rdi
	call	sq2
	movq	%rax, %r12
	movq	$3, %rdi
	call	cube1
	movq	%rax, %r13
	movq	$3, %rdi
	call	cube2
	movq	%rax, %rsi
	movq	%rbx, %r8
	addq	%r12, %r8
	leaq	(%r13,%rsi,1), %rdi
	leaq	(%r8,%rdi,1), %rax
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end23:
	.size	use, .Lfunc_end23-use
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

