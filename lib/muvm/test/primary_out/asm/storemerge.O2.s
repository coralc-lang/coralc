	.att_syntax
	.file "muvm"

	.text
	.globl	merge                           # -- Begin function merge
	.p2align	4
	.type	merge,@function
merge:                                  # @merge
	.cfi_startproc
# %bb.0:
.LBB2_4:
	movq	$2459565876208275729, %r10
	movq	%r10, arr(%rip)
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end2:
	.size	merge, .Lfunc_end2-merge
	.cfi_endproc
                                        # -- End function


	.text
	.globl	split                           # -- Begin function split
	.p2align	4
	.type	split,@function
split:                                  # @split
	.cfi_startproc
# %bb.0:
.LBB14_16:
	leaq	arr(%rip), %r11
	leaq	8(%r11), %rdi
	movl	$858993459, (%rdi)
	leaq	arr(%rip), %r11
	leaq	12(%r11), %rdi
	movl	(%rdi), %esi
	movl	$1145324612, (%rdi)
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end14:
	.size	split, .Lfunc_end14-split
	.cfi_endproc
                                        # -- End function


	.text
	.globl	gap                             # -- Begin function gap
	.p2align	4
	.type	gap,@function
gap:                                    # @gap
	.cfi_startproc
# %bb.0:
.LBB28_30:
	movl	$1, arr(%rip)
	leaq	arr(%rip), %r11
	leaq	8(%r11), %rsi
	movl	$2, (%rsi)
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end28:
	.size	gap, .Lfunc_end28-gap
	.cfi_endproc
                                        # -- End function


	.text
	.globl	dyn                             # -- Begin function dyn
	.p2align	4
	.type	dyn,@function
dyn:                                    # @dyn
	.cfi_startproc
# %bb.0:
.LBB38_41:
	movl	%esi, arr(%rip)
	leaq	arr(%rip), %r11
	leaq	4(%r11), %rsi
	movl	%edi, (%rsi)
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end38:
	.size	dyn, .Lfunc_end38-dyn
	.cfi_endproc
                                        # -- End function


	.text
	.globl	rev                             # -- Begin function rev
	.p2align	4
	.type	rev,@function
rev:                                    # @rev
	.cfi_startproc
# %bb.0:
.LBB49_51:
	movq	$12297829382759365563, %r10
	movq	%r10, arr(%rip)
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end49:
	.size	rev, .Lfunc_end49-rev
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	2, 0x0
	.type	arr,@object
	.globl	arr
arr:
	.zero 16
	.size	arr, .-arr


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

