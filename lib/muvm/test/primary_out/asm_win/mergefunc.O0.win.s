	.text
	.globl	sq1                             # -- Begin function sq1
	.p2align	4
	.def	sq1; .scl 2; .type 32; .endef
sq1:                                    # @sq1
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	sq2                             # -- Begin function sq2
	.p2align	4
	.def	sq2; .scl 2; .type 32; .endef
sq2:                                    # @sq2
	movq	%rcx, %rdi
# %bb.0:
.LBB6_8:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end6:
                                        # -- End function


	.text
	.globl	cube1                           # -- Begin function cube1
	.p2align	4
	.def	cube1; .scl 2; .type 32; .endef
cube1:                                  # @cube1
	movq	%rcx, %rdi
# %bb.0:
.LBB11_13:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end11:
                                        # -- End function


	.text
	.globl	cube2                           # -- Begin function cube2
	.p2align	4
	.def	cube2; .scl 2; .type 32; .endef
cube2:                                  # @cube2
	movq	%rcx, %rdi
# %bb.0:
.LBB17_19:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end17:
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.def	use; .scl 2; .type 32; .endef
use:                                    # @use
	pushq	%rbx
	pushq	%r12
	pushq	%r13
# %bb.0:
.LBB23_24:
	subq	$32, %rsp
	movq	$3, %rcx
	call	sq1
	addq	$32, %rsp
	movq	%rax, %rbx
	subq	$32, %rsp
	movq	$3, %rcx
	call	sq2
	addq	$32, %rsp
	movq	%rax, %r12
	subq	$32, %rsp
	movq	$3, %rcx
	call	cube1
	addq	$32, %rsp
	movq	%rax, %r13
	subq	$32, %rsp
	movq	$3, %rcx
	call	cube2
	addq	$32, %rsp
	movq	%rax, %rsi
	movq	%rbx, %r8
	addq	%r12, %r8
	leaq	(%r13,%rsi,1), %rdi
	leaq	(%r8,%rdi,1), %rax
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end23:
                                        # -- End function



