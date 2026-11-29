	.text
	.globl	t                               # -- Begin function t
	.p2align	4
	.def	t; .scl 2; .type 32; .endef
t:                                      # @t
	movl	%ecx, %r8d
# %bb.0:
.LBB1_3:
	movl	%r8d, %edi
	sar	$31, %edi
	movl	%edi, %r9d
	andl	$7, %r9d
	leal	(%r8,%r9,1), %edi
	movl	%edi, %esi
	sar	$3, %esi
	andl	$7, %edi
	movl	%edi, %eax
	subl	%r9d, %eax
	movl	%r8d, %edi
	shr	$4, %edi
	andl	$15, %r8d
	addl	%esi, %eax
	addl	%edi, %r8d
	addl	%r8d, %eax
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
	movq	%rcx, %rsi
# %bb.0:
.LBB20_22:
	movq	%rsi, %rdi
	sar	$63, %rdi
	andq	$1023, %rdi
	addq	%rdi, %rsi
	movq	%rsi, %r8
	sar	$10, %r8
	andq	$1023, %rsi
	subq	%rdi, %rsi
	addq	%r8, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end20:
                                        # -- End function



