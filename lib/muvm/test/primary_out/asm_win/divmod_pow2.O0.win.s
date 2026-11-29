	.text
	.globl	t                               # -- Begin function t
	.p2align	4
	.def	t; .scl 2; .type 32; .endef
t:                                      # @t
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
	movl	%edi, %eax
	cltd
	movl	$8, %r10d
	idivl	%r10d
	movl	%edi, %eax
	cltd
	movl	$8, %r10d
	idivl	%r10d
	movl	%edx, %r8d
	movl	%edi, %eax
	xorl	%edx, %edx
	movl	$16, %r10d
	divl	%r10d
	movl	%eax, %r9d
	movl	%edx, %esi
	addl	%r8d, %eax
	addl	%esi, %r9d
	addl	%r9d, %eax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	negdiv                          # -- Begin function negdiv
	.p2align	4
	.def	negdiv; .scl 2; .type 32; .endef
negdiv:                                 # @negdiv
	movl	%ecx, %edi
# %bb.0:
.LBB14_16:
	movl	%edi, %eax
	cltd
	movl	$4294967288, %r10d
	idivl	%r10d
	movl	%eax, %esi
	movl	%esi, %eax
	retq
.Lfunc_end14:
                                        # -- End function


	.text
	.globl	wide                            # -- Begin function wide
	.p2align	4
	.def	wide; .scl 2; .type 32; .endef
wide:                                   # @wide
	movq	%rcx, %rdi
# %bb.0:
.LBB20_22:
	movq	%rdi, %rax
	cqo
	movq	$1024, %r10
	idivq	%r10
	movq	%rax, %r8
	movq	%rdx, %rsi
	leaq	(%r8,%rsi,1), %rax
	retq
.Lfunc_end20:
                                        # -- End function



