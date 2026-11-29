	.att_syntax
	.file "muvm"

	.section	.text.hot.hotfn, "ax", @progbits
	.globl	hotfn                           # -- Begin function hotfn
	.p2align	4
	.type	hotfn,@function
hotfn:                                  # @hotfn
	.cfi_startproc
# %bb.0:
.LBB1_3:
	leaq	1(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	hotfn, .Lfunc_end1-hotfn
	.cfi_endproc
                                        # -- End function


	.section	.text.unlikely.coldfn, "ax", @progbits
	.globl	coldfn                          # -- Begin function coldfn
	.p2align	4
	.type	coldfn,@function
coldfn:                                 # @coldfn
	.cfi_startproc
# %bb.0:
.LBB7_9:
	leaq	2(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	coldfn, .Lfunc_end7-coldfn
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
.LBB13_14:
	movl	$6, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end13:
	.size	main, .Lfunc_end13-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

