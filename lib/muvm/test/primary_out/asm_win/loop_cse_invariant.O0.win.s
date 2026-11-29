	.text
	.globl	run                             # -- Begin function run
	.p2align	4
	.def	run; .scl 2; .type 32; .endef
run:                                    # @run
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$32, %rsp
	movq	%rcx, %rdi
# %bb.0:
.LBB1_3:
	leaq	-32(%rbp), %r11
	movq	$99, (%r11)
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB1_4:
	leaq	-32(%rbp), %r11
	movq	(%r11), %rax
	addq	$7, %rax
	imulq	$2, %rax
	addq	%rax, %r9
# %bb.2:
.LBB1_5:
	addq	$1, %r8
	cmpq	%rdi, %r8
	jl	.LBB1_4
# %bb.3:
.LBB1_6:
	movq	%r9, %rax
	movq	%rbp, %rsp
	popq	%rbp
	retq
.Lfunc_end1:
                                        # -- End function



