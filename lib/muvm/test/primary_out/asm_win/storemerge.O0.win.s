	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.def	merge; .scl 2; .type 32; .endef
merge:                                  # @merge
	movq	%rcx, %rdi
# %bb.0:
.LBB2_4:
	leaq	arr(%rip), %r11
	movq	%r11, %rsi
	movl	$286331153, (%rsi)
	leaq	arr(%rip), %r11
	leaq	4(%r11), %rsi
	movl	$572662306, (%rsi)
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
	leaq	arr(%rip), %r11
	leaq	8(%r11), %rdi
	movl	$858993459, (%rdi)
	leaq	arr(%rip), %r11
	leaq	12(%r11), %rdi
	movl	(%rdi), %esi
	movl	$1145324612, (%rdi)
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
	leaq	arr(%rip), %r11
	movq	%r11, %rsi
	movl	$1, (%rsi)
	leaq	arr(%rip), %r11
	leaq	8(%r11), %rsi
	movl	$2, (%rsi)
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
	leaq	arr(%rip), %r11
	movq	%r11, %r8
	movl	%esi, (%r8)
	leaq	arr(%rip), %r11
	leaq	4(%r11), %rsi
	movl	%edi, (%rsi)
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
	leaq	arr(%rip), %r11
	leaq	4(%r11), %rsi
	movl	$2863311530, (%rsi)
	leaq	arr(%rip), %r11
	movq	%r11, %rsi
	movl	$3149642683, (%rsi)
	movq	%rdi, %rax
	retq
.Lfunc_end49:
                                        # -- End function


	.section	.data, "aw"
	.p2align	2, 0x0
	.globl	arr
arr:
	.zero 16


