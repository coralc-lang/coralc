	.att_syntax
	.file "muvm"

	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	.cfi_offset %rbx, -24
	pushq	%r12
	.cfi_offset %r12, -32
	pushq	%r13
	.cfi_offset %r13, -40
	pushq	%r14
	.cfi_offset %r14, -48
	pushq	%r15
	.cfi_offset %r15, -56
	subq	$24, %rsp
# %bb.0:
.LBB1_2:
	movq	$5, %rdi
	call	tiny
	movq	%rax, %rbx
	movq	$5, %r12
	addq	$20, %r12
	movq	$5, %rdi
	call	neg_hint
	movq	%rax, %r13
	call	const42
	movq	%rax, %r14
	movq	$7, %rdi
	call	param_const
	movq	%rax, %r15
	xorl	%edi, %edi
	call	multi_ret
	movq	%rax, -48(%rbp)
	movq	$2, %rdi
	call	switch_ret
	movq	%rax, -56(%rbp)
	movq	$3, %rdi
	call	rec
	movq	%rax, -64(%rbp)
	movq	$1, %rdi
	call	big_body
	movq	%rax, %rdi
	movq	%rbx, %rsi
	addq	%r12, %rsi
	addq	$99, %rsi
	addq	%r13, %rsi
	addq	%r14, %rsi
	addq	%r15, %rsi
	addq	-48(%rbp), %rsi
	addq	-56(%rbp), %rsi
	addq	-64(%rbp), %rsi
	addq	%rdi, %rsi
	movl	%esi, %eax
	leaq	-40(%rbp), %rsp
	popq	%r15
	.cfi_restore %r15
	popq	%r14
	.cfi_restore %r14
	popq	%r13
	.cfi_restore %r13
	popq	%r12
	.cfi_restore %r12
	popq	%rbx
	.cfi_restore %rbx
	popq	%rbp
	.cfi_restore %rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function


	.text
	.globl	tiny                            # -- Begin function tiny
	.p2align	4
	.type	tiny,@function
tiny:                                   # @tiny
	.cfi_startproc
# %bb.0:
.LBB30_32:
	leaq	10(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end30:
	.size	tiny, .Lfunc_end30-tiny
	.cfi_endproc
                                        # -- End function


	.text
	.globl	tiny_hint                       # -- Begin function tiny_hint
	.p2align	4
	.type	tiny_hint,@function
tiny_hint:                              # @tiny_hint
	.cfi_startproc
# %bb.0:
.LBB36_38:
	leaq	20(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end36:
	.size	tiny_hint, .Lfunc_end36-tiny_hint
	.cfi_endproc
                                        # -- End function


	.text
	.globl	always3                         # -- Begin function always3
	.p2align	4
	.type	always3,@function
always3:                                # @always3
	.cfi_startproc
# %bb.0:
.LBB42_44:
	movq	$99, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end42:
	.size	always3, .Lfunc_end42-always3
	.cfi_endproc
                                        # -- End function


	.text
	.globl	neg_hint                        # -- Begin function neg_hint
	.p2align	4
	.type	neg_hint,@function
neg_hint:                               # @neg_hint
	.cfi_startproc
# %bb.0:
.LBB73_75:
	leaq	30(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end73:
	.size	neg_hint, .Lfunc_end73-neg_hint
	.cfi_endproc
                                        # -- End function


	.text
	.globl	const42                         # -- Begin function const42
	.p2align	4
	.type	const42,@function
const42:                                # @const42
	.cfi_startproc
# %bb.0:
.LBB79_80:
	movq	$42, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end79:
	.size	const42, .Lfunc_end79-const42
	.cfi_endproc
                                        # -- End function


	.text
	.globl	param_const                     # -- Begin function param_const
	.p2align	4
	.type	param_const,@function
param_const:                            # @param_const
	.cfi_startproc
# %bb.0:
.LBB83_85:
	leaq	1(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end83:
	.size	param_const, .Lfunc_end83-param_const
	.cfi_endproc
                                        # -- End function


	.text
	.globl	multi_ret                       # -- Begin function multi_ret
	.p2align	4
	.type	multi_ret,@function
multi_ret:                              # @multi_ret
	.cfi_startproc
# %bb.0:
.LBB88_90:
	testq	%rdi, %rdi
	je	.LBB88_91
# %bb.2:
.LBB88_92:
	movq	$4, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB88_91:
	movq	$3, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end88:
	.size	multi_ret, .Lfunc_end88-multi_ret
	.cfi_endproc
                                        # -- End function


	.text
	.globl	switch_ret                      # -- Begin function switch_ret
	.p2align	4
	.type	switch_ret,@function
switch_ret:                             # @switch_ret
	.cfi_startproc
# %bb.0:
.LBB98_100:
	movq	%rdi, %r10
	subq	$1, %r10
	cmpq	$1, %r10
	ja	.LBB98_103
	leaq	.LJTI98_104(%rip), %r11
	movslq	(%r11,%r10,4), %r10
	addq	%r11, %r10
	jmp	*%r10
	.section	.rodata
	.p2align	2
.LJTI98_104:
	.long .LBB98_101-.LJTI98_104
	.long .LBB98_102-.LJTI98_104
	.text
# %bb.3:
.LBB98_103:
	movq	$33, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB98_101:
	movq	$11, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB98_102:
	movq	$22, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end98:
	.size	switch_ret, .Lfunc_end98-switch_ret
	.cfi_endproc
                                        # -- End function


	.text
	.globl	rec                             # -- Begin function rec
	.p2align	4
	.type	rec,@function
rec:                                    # @rec
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB111_113:
	testq	%rdi, %rdi
	jle	.LBB111_115
# %bb.1:
.LBB111_114:
	subq	$1, %rdi
	call	rec
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB111_115:
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end111:
	.size	rec, .Lfunc_end111-rec
	.cfi_endproc
                                        # -- End function


	.text
	.globl	big_body                        # -- Begin function big_body
	.p2align	4
	.type	big_body,@function
big_body:                               # @big_body
	.cfi_startproc
# %bb.0:
.LBB122_124:
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	addq	$1, %rdi
	leaq	1(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end122:
	.size	big_body, .Lfunc_end122-big_body
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

