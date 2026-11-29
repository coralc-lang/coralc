	.text
	.globl	rec                             # -- Begin function rec
	.p2align	4
	.def	rec; .scl 2; .type 32; .endef
rec:                                    # @rec
	subq	$8, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	testq	%rdi, %rdi
	je	.LBB1_4
# %bb.2:
.LBB1_5:
	subq	$1, %rdi
	subq	$32, %rsp
	movq	%rdi, %rcx
	call	rec
	addq	$32, %rsp
	movq	%rax, %rsi
	movq	%rsi, %rax
	addq	$8, %rsp
	retq
# %bb.1:
.LBB1_4:
	xorl	%eax, %eax
	addq	$8, %rsp
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	fwd                             # -- Begin function fwd
	.p2align	4
	.def	fwd; .scl 2; .type 32; .endef
fwd:                                    # @fwd
	subq	$8, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB16_18:
	subq	$32, %rsp
	movq	%rdi, %rcx
	call	ext
	addq	$32, %rsp
	movq	%rax, %rsi
	movq	%rsi, %rax
	addq	$8, %rsp
	retq
.Lfunc_end16:
                                        # -- End function


	.text
	.globl	notail                          # -- Begin function notail
	.p2align	4
	.def	notail; .scl 2; .type 32; .endef
notail:                                 # @notail
	pushq	%rbx
	movq	%rcx, %rdi
	movq	%rdx, %rbx
# %bb.0:
.LBB21_24:
	subq	$32, %rsp
	movq	%rdi, %rcx
	call	ext
	addq	$32, %rsp
	movq	%rax, %rsi
	addq	%rbx, %rsi
	movq	%rsi, %rax
	popq	%rbx
	retq
.Lfunc_end21:
                                        # -- End function



