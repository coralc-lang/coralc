	.text
	.globl	pos                             # -- Begin function pos
	.p2align	4
	.def	pos; .scl 2; .type 32; .endef
pos:                                    # @pos
	movl	%ecx, %r8d
	movq	%rdx, %rsi
# %bb.0:
.LBB1_4:
	testl	%r8d, %r8d
	je	.Lphi1_92_f
	xorl	%edi, %edi
	jmp	.LBB1_5
.Lphi1_92_f:
	xorl	%esi, %esi
# %bb.3:
.LBB1_10:
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB1_5:
	cmpq	%rsi, %rdi
	jge	.Lphi1_15_f
	jmp	.LBB1_6
.Lphi1_15_f:
	movq	%rdi, %rsi
	jmp	.LBB1_10
# %bb.2:
.LBB1_6:
	leaq	1(%rdi), %rax
	movq	%rax, %rdi
	jmp	.LBB1_5
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	posarg                          # -- Begin function posarg
	.p2align	4
	.def	posarg; .scl 2; .type 32; .endef
posarg:                                 # @posarg
	movl	%ecx, %r8d
	movq	%rdx, %rsi
# %bb.0:
.LBB29_32:
	testl	%r8d, %r8d
	je	.Lphi29_152_f
	xorl	%edi, %edi
	jmp	.LBB29_33
.Lphi29_152_f:
	xorl	%esi, %esi
# %bb.3:
.LBB29_38:
	movq	%rsi, %rax
	retq
# %bb.1:
.LBB29_33:
	cmpq	%rsi, %rdi
	jge	.Lphi29_42_f
	jmp	.LBB29_34
.Lphi29_42_f:
	movq	%rdi, %rsi
	jmp	.LBB29_38
# %bb.2:
.LBB29_34:
	leaq	1(%rdi), %r9
	movq	%r9, %rdi
	jmp	.LBB29_33
.Lfunc_end29:
                                        # -- End function


	.text
	.globl	neg                             # -- Begin function neg
	.p2align	4
	.def	neg; .scl 2; .type 32; .endef
neg:                                    # @neg
	movq	%rcx, %rdi
# %bb.0:
.LBB54_56:
	xorl	%r10d, %r10d
	cmpq	%rdi, %r10
	jge	.Lphi54_237_f
	jmp	.LBB54_213
.Lphi54_237_f:
	xorl	%edi, %edi
# %bb.1:
.LBB54_62:
	movq	%rdi, %rax
	retq
# %bb.2:
.LBB54_213:
	movq	$1, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_245_f
	jmp	.LBB54_214
.Lphi54_245_f:
	movq	$1, %rdi
	jmp	.LBB54_62
# %bb.3:
.LBB54_214:
	movq	$2, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_253_f
	jmp	.LBB54_217
.Lphi54_253_f:
	movq	$2, %rdi
	jmp	.LBB54_62
# %bb.4:
.LBB54_217:
	movq	$3, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_261_f
	jmp	.LBB54_218
.Lphi54_261_f:
	movq	$3, %rdi
	jmp	.LBB54_62
# %bb.5:
.LBB54_218:
	movq	$4, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_269_f
	jmp	.LBB54_221
.Lphi54_269_f:
	movq	$4, %rdi
	jmp	.LBB54_62
# %bb.6:
.LBB54_221:
	movq	$5, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_277_f
	jmp	.LBB54_222
.Lphi54_277_f:
	movq	$5, %rdi
	jmp	.LBB54_62
# %bb.7:
.LBB54_222:
	movq	$6, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_285_f
	jmp	.LBB54_225
.Lphi54_285_f:
	movq	$6, %rdi
	jmp	.LBB54_62
# %bb.8:
.LBB54_225:
	movq	$7, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_293_f
	jmp	.LBB54_226
.Lphi54_293_f:
	movq	$7, %rdi
	jmp	.LBB54_62
# %bb.9:
.LBB54_226:
	movq	$8, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_301_f
	jmp	.LBB54_229
.Lphi54_301_f:
	movq	$8, %rdi
	jmp	.LBB54_62
# %bb.10:
.LBB54_229:
	movq	$9, %r10
	cmpq	%rdi, %r10
	jge	.Lphi54_309_f
	jmp	.LBB54_230
.Lphi54_309_f:
	movq	$9, %rdi
	jmp	.LBB54_62
# %bb.11:
.LBB54_230:
	movq	$30, %rdi
	jmp	.LBB54_62
.Lfunc_end54:
                                        # -- End function



