	.att_syntax
	.file "muvm"

	.text
	.globl	deadmid                         # -- Begin function deadmid
	.p2align	4
	.type	deadmid,@function
deadmid:                                # @deadmid
	.cfi_startproc
	movq	%rdi, %r10
	movq	%rsi, %rdi
	movq	%r10, %rsi
# %bb.0:
.LBB1_5:
	leaq	(%rsi,%rdi,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	deadmid, .Lfunc_end1-deadmid
	.cfi_endproc
                                        # -- End function


	.text
	.globl	deadtail                        # -- Begin function deadtail
	.p2align	4
	.type	deadtail,@function
deadtail:                               # @deadtail
	.cfi_startproc
# %bb.0:
.LBB8_11:
	movq	$7, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	deadtail, .Lfunc_end8-deadtail
	.cfi_endproc
                                        # -- End function


	.text
	.globl	allused                         # -- Begin function allused
	.p2align	4
	.type	allused,@function
allused:                                # @allused
	.cfi_startproc
# %bb.0:
.LBB13_16:
	leaq	7(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end13:
	.size	allused, .Lfunc_end13-allused
	.cfi_endproc
                                        # -- End function


	.text
	.globl	external                        # -- Begin function external
	.p2align	4
	.type	external,@function
external:                               # @external
	.cfi_startproc
# %bb.0:
.LBB19_22:
	movq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end19:
	.size	external, .Lfunc_end19-external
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
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB24_25:
	movq	$10, %rdi
	movq	$20, %rsi
	call	deadmid
	movq	%rax, %rbx
	movq	$1, %rdi
	movq	$3, %rsi
	call	deadmid
	movq	%rax, %rdi
	call	deadtail
	movq	%rax, %rdi
	movq	%rbx, %rdi
	call	allused
	movq	%rax, %rdi
	leaq	5(%rdi), %rax
	popq	%rbx
	.cfi_restore %rbx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end24:
	.size	use, .Lfunc_end24-use
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

