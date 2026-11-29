	.text
	.globl	deadmid                         # -- Begin function deadmid
	.p2align	4
	.def	deadmid; .scl 2; .type 32; .endef
deadmid:                                # @deadmid
	movq	%rcx, %rsi
	movq	%r8, %rdi
# %bb.0:
.LBB1_5:
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	deadtail                        # -- Begin function deadtail
	.p2align	4
	.def	deadtail; .scl 2; .type 32; .endef
deadtail:                               # @deadtail
	movq	%rcx, %rdi
# %bb.0:
.LBB8_11:
	movq	%rdi, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	allused                         # -- Begin function allused
	.p2align	4
	.def	allused; .scl 2; .type 32; .endef
allused:                                # @allused
	movq	%rcx, %rsi
	movq	%rdx, %rdi
# %bb.0:
.LBB13_16:
	addq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end13:
                                        # -- End function


	.text
	.globl	external                        # -- Begin function external
	.p2align	4
	.def	external; .scl 2; .type 32; .endef
external:                               # @external
	movq	%rcx, %rdi
# %bb.0:
.LBB19_22:
	movq	%rdi, %rax
	retq
.Lfunc_end19:
                                        # -- End function


	.text
	.globl	use                             # -- Begin function use
	.p2align	4
	.def	use; .scl 2; .type 32; .endef
use:                                    # @use
	pushq	%rbx
	pushq	%r12
	subq	$8, %rsp
# %bb.0:
.LBB24_25:
	subq	$32, %rsp
	movq	$10, %rcx
	movq	$999, %rdx
	movq	$20, %r8
	call	deadmid
	addq	$32, %rsp
	movq	%rax, %rbx
	subq	$32, %rsp
	movq	$1, %rcx
	movq	$2, %rdx
	movq	$3, %r8
	call	deadmid
	addq	$32, %rsp
	movq	%rax, %rdi
	subq	$32, %rsp
	movq	$7, %rcx
	movq	$8, %rdx
	call	deadtail
	addq	$32, %rsp
	movq	%rax, %rdi
	subq	$32, %rsp
	movq	%rbx, %rcx
	movq	%rdi, %rdx
	call	allused
	addq	$32, %rsp
	movq	%rax, %r12
	subq	$32, %rsp
	movq	$5, %rcx
	movq	$6, %rdx
	call	external
	addq	$32, %rsp
	movq	%rax, %rdi
	leaq	(%r12,%rdi,1), %rsi
	movq	%rsi, %rax
	addq	$8, %rsp
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end24:
                                        # -- End function



