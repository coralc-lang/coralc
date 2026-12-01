	.att_syntax
	.file "muvm"

	.text
	.globl	sdiv8                           # -- Begin function sdiv8
	.p2align	4
	.type	sdiv8,@function
sdiv8:                                  # @sdiv8
	.cfi_startproc
# %bb.0:
.LBB1_4:
	movl	%edi, %eax
	cbw
	movl	%esi, %r10d
	idivb	%r10b
	movsbl	%al, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	sdiv8, .Lfunc_end1-sdiv8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	srem8                           # -- Begin function srem8
	.p2align	4
	.type	srem8,@function
srem8:                                  # @srem8
	.cfi_startproc
# %bb.0:
.LBB7_10:
	movl	%edi, %eax
	cbw
	movl	%esi, %r10d
	idivb	%r10b
	movb	%ah, %al
	movsbl	%al, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end7:
	.size	srem8, .Lfunc_end7-srem8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	udiv8                           # -- Begin function udiv8
	.p2align	4
	.type	udiv8,@function
udiv8:                                  # @udiv8
	.cfi_startproc
# %bb.0:
.LBB13_16:
	movl	%edi, %eax
	movzbl	%al, %eax
	movl	%esi, %r10d
	divb	%r10b
	movzbl	%al, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end13:
	.size	udiv8, .Lfunc_end13-udiv8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sdiv16                          # -- Begin function sdiv16
	.p2align	4
	.type	sdiv16,@function
sdiv16:                                 # @sdiv16
	.cfi_startproc
# %bb.0:
.LBB19_22:
	movl	%edi, %eax
	cwd
	movl	%esi, %r10d
	idivw	%r10w
	movswl	%ax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end19:
	.size	sdiv16, .Lfunc_end19-sdiv16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	icmp8                           # -- Begin function icmp8
	.p2align	4
	.type	icmp8,@function
icmp8:                                  # @icmp8
	.cfi_startproc
	movq	%rdi, %r10
	movl	%esi, %edi
	movl	%r10d, %esi
# %bb.0:
.LBB25_28:
	cmpb	%dil, %sil
	setl	%sil
	movzbl	%sil, %esi
	movl	%esi, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end25:
	.size	icmp8, .Lfunc_end25-icmp8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	minmax8                         # -- Begin function minmax8
	.p2align	4
	.type	minmax8,@function
minmax8:                                # @minmax8
	.cfi_startproc
# %bb.0:
.LBB32_35:
	cmpb	%sil, %dil
	setl	%r8b
	movzbl	%r8b, %r8d
	movl	%esi, %eax
	movl	%edi, %r11d
	testb	%r8b, %r8b
	cmovne	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end32:
	.size	minmax8, .Lfunc_end32-minmax8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
# %bb.0:
.LBB39_40:
	movq	$246, %rdi
	movq	$3, %rsi
	call	sdiv8
	movl	%eax, %edi
	movq	$255, %rdi
	movq	$2, %rsi
	call	icmp8
	movl	%eax, %edi
	leal	1(%rdi), %eax
	addq	$8, %rsp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end39:
	.size	main, .Lfunc_end39-main
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

