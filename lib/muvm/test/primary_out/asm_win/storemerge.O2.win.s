	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.def	merge; .scl 2; .type 32; .endef
merge:                                  # @merge
	movq	%rcx, %rdi
# %bb.0:
.LBB2_4:
	movq	$2459565876208275729, %r10
	movq	%r10, arr(%rip)
	movq	%rdi, %rax
	retq
.Lfunc_end2:
                                        # -- End function


	.text
	.globl	split                           # -- Begin function split
	.p2align	4
	.def	split; .scl 2; .type 32; .endef
split:                                  # @split
# %bb.0:
.LBB14_16:
	movl	$858993459, arr+8(%rip)
	movl	arr+12(%rip), %esi
	movl	$1145324612, arr+12(%rip)
	movq	%rsi, %rax
	retq
.Lfunc_end14:
                                        # -- End function


	.text
	.globl	gap                             # -- Begin function gap
	.p2align	4
	.def	gap; .scl 2; .type 32; .endef
gap:                                    # @gap
	movq	%rcx, %rdi
# %bb.0:
.LBB28_30:
	movl	$1, arr(%rip)
	movl	$2, arr+8(%rip)
	movq	%rdi, %rax
	retq
.Lfunc_end28:
                                        # -- End function


	.text
	.globl	dyn                             # -- Begin function dyn
	.p2align	4
	.def	dyn; .scl 2; .type 32; .endef
dyn:                                    # @dyn
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB38_41:
	movl	%esi, arr(%rip)
	movl	%edi, arr+4(%rip)
	movq	%rdi, %rax
	retq
.Lfunc_end38:
                                        # -- End function


	.text
	.globl	rev                             # -- Begin function rev
	.p2align	4
	.def	rev; .scl 2; .type 32; .endef
rev:                                    # @rev
	movq	%rcx, %rdi
# %bb.0:
.LBB49_51:
	movq	$12297829382759365563, %r10
	movq	%r10, arr(%rip)
	movq	%rdi, %rax
	retq
.Lfunc_end49:
                                        # -- End function


	.section	.data, "aw"
	.p2align	2, 0x0
	.globl	arr
arr:
	.zero 16


