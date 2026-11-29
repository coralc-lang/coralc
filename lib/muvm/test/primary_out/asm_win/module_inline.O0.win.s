	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbp
	movq	%rsp, %rbp
	pushq	%rbx
	pushq	%r12
	pushq	%r13
	pushq	%r14
	pushq	%r15
	subq	$24, %rsp
# %bb.0:
.LBB1_2:
	subq	$32, %rsp
	movq	$5, %rcx
	call	tiny
	addq	$32, %rsp
	movq	%rax, %rbx
	movq	$5, %r12
	addq	$20, %r12
	subq	$32, %rsp
	movq	$5, %rcx
	call	neg_hint
	addq	$32, %rsp
	movq	%rax, %r13
	subq	$32, %rsp
	call	const42
	addq	$32, %rsp
	movq	%rax, %r14
	subq	$32, %rsp
	movq	$7, %rcx
	call	param_const
	addq	$32, %rsp
	movq	%rax, %r15
	subq	$32, %rsp
	xorl	%ecx, %ecx
	call	multi_ret
	addq	$32, %rsp
	movq	%rax, -48(%rbp)
	subq	$32, %rsp
	movq	$2, %rcx
	call	switch_ret
	addq	$32, %rsp
	movq	%rax, -56(%rbp)
	subq	$32, %rsp
	movq	$3, %rcx
	call	rec
	addq	$32, %rsp
	movq	%rax, -64(%rbp)
	subq	$32, %rsp
	movq	$1, %rcx
	call	big_body
	addq	$32, %rsp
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
	popq	%r14
	popq	%r13
	popq	%r12
	popq	%rbx
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	tiny                            # -- Begin function tiny
	.p2align	4
	.def	tiny; .scl 2; .type 32; .endef
tiny:                                   # @tiny
	movq	%rcx, %rdi
# %bb.0:
.LBB30_32:
	addq	$10, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end30:
                                        # -- End function


	.text
	.globl	tiny_hint                       # -- Begin function tiny_hint
	.p2align	4
	.def	tiny_hint; .scl 2; .type 32; .endef
tiny_hint:                              # @tiny_hint
	movq	%rcx, %rdi
# %bb.0:
.LBB36_38:
	addq	$20, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end36:
                                        # -- End function


	.text
	.globl	always3                         # -- Begin function always3
	.p2align	4
	.def	always3; .scl 2; .type 32; .endef
always3:                                # @always3
# %bb.0:
.LBB42_44:
	movq	$99, %rax
	retq
.Lfunc_end42:
                                        # -- End function


	.text
	.globl	neg_hint                        # -- Begin function neg_hint
	.p2align	4
	.def	neg_hint; .scl 2; .type 32; .endef
neg_hint:                               # @neg_hint
	movq	%rcx, %rdi
# %bb.0:
.LBB73_75:
	addq	$30, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end73:
                                        # -- End function


	.text
	.globl	const42                         # -- Begin function const42
	.p2align	4
	.def	const42; .scl 2; .type 32; .endef
const42:                                # @const42
# %bb.0:
.LBB79_80:
	movq	$42, %rax
	retq
.Lfunc_end79:
                                        # -- End function


	.text
	.globl	param_const                     # -- Begin function param_const
	.p2align	4
	.def	param_const; .scl 2; .type 32; .endef
param_const:                            # @param_const
	movq	%rcx, %rdi
# %bb.0:
.LBB83_85:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end83:
                                        # -- End function


	.text
	.globl	multi_ret                       # -- Begin function multi_ret
	.p2align	4
	.def	multi_ret; .scl 2; .type 32; .endef
multi_ret:                              # @multi_ret
	movq	%rcx, %rdi
# %bb.0:
.LBB88_90:
	testq	%rdi, %rdi
	je	.LBB88_91
# %bb.2:
.LBB88_92:
	movq	$4, %rax
	retq
# %bb.1:
.LBB88_91:
	movq	$3, %rax
	retq
.Lfunc_end88:
                                        # -- End function


	.text
	.globl	switch_ret                      # -- Begin function switch_ret
	.p2align	4
	.def	switch_ret; .scl 2; .type 32; .endef
switch_ret:                             # @switch_ret
	movq	%rcx, %rdi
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
	.section	.rdata, "dr"
	.p2align	2
.LJTI98_104:
	.long .LBB98_101-.LJTI98_104
	.long .LBB98_102-.LJTI98_104
	.text
# %bb.3:
.LBB98_103:
	movq	$33, %rax
	retq
# %bb.1:
.LBB98_101:
	movq	$11, %rax
	retq
# %bb.2:
.LBB98_102:
	movq	$22, %rax
	retq
.Lfunc_end98:
                                        # -- End function


	.text
	.globl	rec                             # -- Begin function rec
	.p2align	4
	.def	rec; .scl 2; .type 32; .endef
rec:                                    # @rec
	subq	$8, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB111_113:
	testq	%rdi, %rdi
	jle	.LBB111_115
# %bb.1:
.LBB111_114:
	subq	$1, %rdi
	subq	$32, %rsp
	movq	%rdi, %rcx
	call	rec
	addq	$32, %rsp
	movq	%rax, %rsi
	movq	%rsi, %rax
	addq	$8, %rsp
	retq
# %bb.2:
.LBB111_115:
	xorl	%eax, %eax
	addq	$8, %rsp
	retq
.Lfunc_end111:
                                        # -- End function


	.text
	.globl	big_body                        # -- Begin function big_body
	.p2align	4
	.def	big_body; .scl 2; .type 32; .endef
big_body:                               # @big_body
	movq	%rcx, %rdi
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
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end122:
                                        # -- End function



