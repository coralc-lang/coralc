	.text
	.globl	deadmid                         # -- Begin function deadmid
	.p2align	4
	.def	deadmid; .scl 2; .type 32; .endef
deadmid:                                # @deadmid
	movq	%rcx, %rsi
	movq	%rdx, %rdi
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
# %bb.0:
.LBB8_11:
	movq	$7, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	allused                         # -- Begin function allused
	.p2align	4
	.def	allused; .scl 2; .type 32; .endef
allused:                                # @allused
	movq	%rcx, %rdi
# %bb.0:
.LBB13_16:
	addq	$7, %rdi
	movq	%rdi, %rax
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
# %bb.0:
.LBB24_25:
	subq	$32, %rsp
	movq	$10, %rcx
	movq	$20, %rdx
	call	deadmid
	addq	$32, %rsp
	movq	%rax, %rbx
	subq	$32, %rsp
	movq	$1, %rcx
	movq	$3, %rdx
	call	deadmid
	addq	$32, %rsp
	movq	%rax, %rdi
	subq	$32, %rsp
	call	deadtail
	addq	$32, %rsp
	movq	%rax, %rdi
	subq	$32, %rsp
	movq	%rbx, %rcx
	call	allused
	addq	$32, %rsp
	movq	%rax, %rdi
	addq	$5, %rdi
	movq	%rdi, %rax
	popq	%rbx
	retq
.Lfunc_end24:
                                        # -- End function



