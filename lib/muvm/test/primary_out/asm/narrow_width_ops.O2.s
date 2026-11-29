	.att_syntax
	.file "muvm"

	.text
	.globl	t_abs_i8                        # -- Begin function t_abs_i8
	.p2align	4
	.type	t_abs_i8,@function
t_abs_i8:                               # @t_abs_i8
	.cfi_startproc
# %bb.0:
.LBB1_3:
	movl	%edi, %eax
	movsbl	%al, %eax
	movl	%eax, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %eax
	subl	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	t_abs_i8, .Lfunc_end1-t_abs_i8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_abs_i16                       # -- Begin function t_abs_i16
	.p2align	4
	.type	t_abs_i16,@function
t_abs_i16:                              # @t_abs_i16
	.cfi_startproc
# %bb.0:
.LBB6_8:
	movl	%edi, %eax
	movswl	%ax, %eax
	movl	%eax, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %eax
	subl	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end6:
	.size	t_abs_i16, .Lfunc_end6-t_abs_i16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_abs_i32                       # -- Begin function t_abs_i32
	.p2align	4
	.type	t_abs_i32,@function
t_abs_i32:                              # @t_abs_i32
	.cfi_startproc
# %bb.0:
.LBB11_13:
	movl	%edi, %eax
	movl	%eax, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %eax
	subl	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end11:
	.size	t_abs_i32, .Lfunc_end11-t_abs_i32
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_smin_i32                      # -- Begin function t_smin_i32
	.p2align	4
	.type	t_smin_i32,@function
t_smin_i32:                             # @t_smin_i32
	.cfi_startproc
# %bb.0:
.LBB16_19:
	movl	%edi, %eax
	movl	%esi, %r11d
	cmpl	%r11d, %eax
	cmovg	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end16:
	.size	t_smin_i32, .Lfunc_end16-t_smin_i32
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_umin_i16                      # -- Begin function t_umin_i16
	.p2align	4
	.type	t_umin_i16,@function
t_umin_i16:                             # @t_umin_i16
	.cfi_startproc
# %bb.0:
.LBB22_25:
	movl	%edi, %eax
	movl	%esi, %r11d
	cmpl	%r11d, %eax
	cmova	%r11d, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end22:
	.size	t_umin_i16, .Lfunc_end22-t_umin_i16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_ctpop_i8                      # -- Begin function t_ctpop_i8
	.p2align	4
	.type	t_ctpop_i8,@function
t_ctpop_i8:                             # @t_ctpop_i8
	.cfi_startproc
# %bb.0:
.LBB28_30:
	movl	%edi, %eax
	movzbl	%al, %eax
	popcntl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end28:
	.size	t_ctpop_i8, .Lfunc_end28-t_ctpop_i8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_ctlz_i16                      # -- Begin function t_ctlz_i16
	.p2align	4
	.type	t_ctlz_i16,@function
t_ctlz_i16:                             # @t_ctlz_i16
	.cfi_startproc
# %bb.0:
.LBB33_35:
	movl	%edi, %eax
	movzwl	%ax, %eax
	lzcntl	%eax, %eax
	subl	$16, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end33:
	.size	t_ctlz_i16, .Lfunc_end33-t_ctlz_i16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_cttz_i32                      # -- Begin function t_cttz_i32
	.p2align	4
	.type	t_cttz_i32,@function
t_cttz_i32:                             # @t_cttz_i32
	.cfi_startproc
# %bb.0:
.LBB38_40:
	movl	%edi, %eax
	tzcntl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end38:
	.size	t_cttz_i32, .Lfunc_end38-t_cttz_i32
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_mulhi_i32                     # -- Begin function t_mulhi_i32
	.p2align	4
	.type	t_mulhi_i32,@function
t_mulhi_i32:                            # @t_mulhi_i32
	.cfi_startproc
# %bb.0:
.LBB43_46:
	movl	%edi, %eax
	movl	%esi, %r10d
	mull	%r10d
	movq	%rdx, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end43:
	.size	t_mulhi_i32, .Lfunc_end43-t_mulhi_i32
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_smulhi_i16                    # -- Begin function t_smulhi_i16
	.p2align	4
	.type	t_smulhi_i16,@function
t_smulhi_i16:                           # @t_smulhi_i16
	.cfi_startproc
# %bb.0:
.LBB49_52:
	movl	%edi, %eax
	movswl	%ax, %eax
	movl	%esi, %r10d
	movswl	%cx, %ecx
	imull	%r10d
	movl	%eax, %eax
	sarl	$16, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end49:
	.size	t_smulhi_i16, .Lfunc_end49-t_smulhi_i16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_bswap_i16                     # -- Begin function t_bswap_i16
	.p2align	4
	.type	t_bswap_i16,@function
t_bswap_i16:                            # @t_bswap_i16
	.cfi_startproc
# %bb.0:
.LBB55_57:
	movl	%edi, %eax
	rolw	$8, %ax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end55:
	.size	t_bswap_i16, .Lfunc_end55-t_bswap_i16
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_rotl_i8                       # -- Begin function t_rotl_i8
	.p2align	4
	.type	t_rotl_i8,@function
t_rotl_i8:                              # @t_rotl_i8
	.cfi_startproc
# %bb.0:
.LBB60_63:
	movl	%edi, %eax
	pushq	%rcx
	movl	%esi, %ecx
	rolb	%cl, %al
	popq	%rcx
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end60:
	.size	t_rotl_i8, .Lfunc_end60-t_rotl_i8
	.cfi_endproc
                                        # -- End function


	.text
	.globl	t_sw_i32                        # -- Begin function t_sw_i32
	.p2align	4
	.type	t_sw_i32,@function
t_sw_i32:                               # @t_sw_i32
	.cfi_startproc
# %bb.0:
.LBB66_68:
	movl	%edi, %r10d
	subl	$1, %r10d
	cmpl	$2, %r10d
	ja	.LBB66_72
	leaq	.LJTI66_76(%rip), %r11
	movslq	(%r11,%r10,4), %r10
	addq	%r11, %r10
	jmp	*%r10
	.section	.rodata
	.p2align	2
.LJTI66_76:
	.long .LBB66_69-.LJTI66_76
	.long .LBB66_70-.LJTI66_76
	.long .LBB66_71-.LJTI66_76
	.text
# %bb.4:
.LBB66_72:
	xorl	%eax, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB66_69:
	movl	$10, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB66_70:
	movl	$20, %eax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.3:
.LBB66_71:
	movl	$30, %eax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end66:
	.size	t_sw_i32, .Lfunc_end66-t_sw_i32
	.cfi_endproc
                                        # -- End function



	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

