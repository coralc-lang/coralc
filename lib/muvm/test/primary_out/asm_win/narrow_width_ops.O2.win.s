	.text
	.globl	t_abs_i8                        # -- Begin function t_abs_i8
	.p2align	4
	.def	t_abs_i8; .scl 2; .type 32; .endef
t_abs_i8:                               # @t_abs_i8
	movl	%ecx, %edi
# %bb.0:
.LBB1_3:
	movl	%edi, %esi
	movsbl	%sil, %esi
	movl	%esi, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %esi
	subl	%r11d, %esi
	movl	%esi, %eax
	retq
.Lfunc_end1:
                                        # -- End function


	.text
	.globl	t_abs_i16                       # -- Begin function t_abs_i16
	.p2align	4
	.def	t_abs_i16; .scl 2; .type 32; .endef
t_abs_i16:                              # @t_abs_i16
	movl	%ecx, %edi
# %bb.0:
.LBB6_8:
	movl	%edi, %esi
	movswl	%si, %esi
	movl	%esi, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %esi
	subl	%r11d, %esi
	movl	%esi, %eax
	retq
.Lfunc_end6:
                                        # -- End function


	.text
	.globl	t_abs_i32                       # -- Begin function t_abs_i32
	.p2align	4
	.def	t_abs_i32; .scl 2; .type 32; .endef
t_abs_i32:                              # @t_abs_i32
	movl	%ecx, %edi
# %bb.0:
.LBB11_13:
	movl	%edi, %esi
	movl	%esi, %r11d
	sarl	$31, %r11d
	xorl	%r11d, %esi
	subl	%r11d, %esi
	movl	%esi, %eax
	retq
.Lfunc_end11:
                                        # -- End function


	.text
	.globl	t_smin_i32                      # -- Begin function t_smin_i32
	.p2align	4
	.def	t_smin_i32; .scl 2; .type 32; .endef
t_smin_i32:                             # @t_smin_i32
	movl	%ecx, %edi
	movl	%edx, %esi
# %bb.0:
.LBB16_19:
	movl	%edi, %eax
	movl	%esi, %r11d
	cmpl	%r11d, %eax
	cmovg	%r11d, %eax
	retq
.Lfunc_end16:
                                        # -- End function


	.text
	.globl	t_umin_i16                      # -- Begin function t_umin_i16
	.p2align	4
	.def	t_umin_i16; .scl 2; .type 32; .endef
t_umin_i16:                             # @t_umin_i16
	movl	%ecx, %edi
	movl	%edx, %esi
# %bb.0:
.LBB22_25:
	movl	%edi, %eax
	movl	%esi, %r11d
	cmpl	%r11d, %eax
	cmova	%r11d, %eax
	retq
.Lfunc_end22:
                                        # -- End function


	.text
	.globl	t_ctpop_i8                      # -- Begin function t_ctpop_i8
	.p2align	4
	.def	t_ctpop_i8; .scl 2; .type 32; .endef
t_ctpop_i8:                             # @t_ctpop_i8
	movl	%ecx, %edi
# %bb.0:
.LBB28_30:
	movl	%edi, %esi
	movzbl	%sil, %esi
	popcntl	%esi, %esi
	movl	%esi, %eax
	retq
.Lfunc_end28:
                                        # -- End function


	.text
	.globl	t_ctlz_i16                      # -- Begin function t_ctlz_i16
	.p2align	4
	.def	t_ctlz_i16; .scl 2; .type 32; .endef
t_ctlz_i16:                             # @t_ctlz_i16
	movl	%ecx, %edi
# %bb.0:
.LBB33_35:
	movl	%edi, %esi
	movzwl	%si, %esi
	lzcntl	%esi, %esi
	subl	$16, %esi
	movl	%esi, %eax
	retq
.Lfunc_end33:
                                        # -- End function


	.text
	.globl	t_cttz_i32                      # -- Begin function t_cttz_i32
	.p2align	4
	.def	t_cttz_i32; .scl 2; .type 32; .endef
t_cttz_i32:                             # @t_cttz_i32
	movl	%ecx, %edi
# %bb.0:
.LBB38_40:
	movl	%edi, %esi
	tzcntl	%esi, %esi
	movl	%esi, %eax
	retq
.Lfunc_end38:
                                        # -- End function


	.text
	.globl	t_mulhi_i32                     # -- Begin function t_mulhi_i32
	.p2align	4
	.def	t_mulhi_i32; .scl 2; .type 32; .endef
t_mulhi_i32:                            # @t_mulhi_i32
	movl	%ecx, %edi
	movl	%edx, %esi
# %bb.0:
.LBB43_46:
	movl	%edi, %eax
	movl	%esi, %r10d
	mull	%r10d
	movq	%rdx, %rax
	retq
.Lfunc_end43:
                                        # -- End function


	.text
	.globl	t_smulhi_i16                    # -- Begin function t_smulhi_i16
	.p2align	4
	.def	t_smulhi_i16; .scl 2; .type 32; .endef
t_smulhi_i16:                           # @t_smulhi_i16
	movl	%ecx, %edi
	movl	%edx, %esi
# %bb.0:
.LBB49_52:
	movl	%edi, %eax
	movswl	%ax, %eax
	movl	%esi, %r10d
	movswl	%cx, %ecx
	imull	%r10d
	movl	%eax, %eax
	sarl	$16, %eax
	retq
.Lfunc_end49:
                                        # -- End function


	.text
	.globl	t_bswap_i16                     # -- Begin function t_bswap_i16
	.p2align	4
	.def	t_bswap_i16; .scl 2; .type 32; .endef
t_bswap_i16:                            # @t_bswap_i16
	movl	%ecx, %edi
# %bb.0:
.LBB55_57:
	movl	%edi, %esi
	rolw	$8, %si
	movl	%esi, %eax
	retq
.Lfunc_end55:
                                        # -- End function


	.text
	.globl	t_rotl_i8                       # -- Begin function t_rotl_i8
	.p2align	4
	.def	t_rotl_i8; .scl 2; .type 32; .endef
t_rotl_i8:                              # @t_rotl_i8
	movl	%ecx, %edi
	movl	%edx, %esi
# %bb.0:
.LBB60_63:
	movl	%edi, %eax
	pushq	%rcx
	movl	%esi, %ecx
	rolb	%cl, %al
	popq	%rcx
	retq
.Lfunc_end60:
                                        # -- End function


	.text
	.globl	t_sw_i32                        # -- Begin function t_sw_i32
	.p2align	4
	.def	t_sw_i32; .scl 2; .type 32; .endef
t_sw_i32:                               # @t_sw_i32
	movl	%ecx, %edi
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
	.section	.rdata, "dr"
	.p2align	2
.LJTI66_76:
	.long .LBB66_69-.LJTI66_76
	.long .LBB66_70-.LJTI66_76
	.long .LBB66_71-.LJTI66_76
	.text
# %bb.4:
.LBB66_72:
	xorl	%eax, %eax
	retq
# %bb.1:
.LBB66_69:
	movl	$10, %eax
	retq
# %bb.2:
.LBB66_70:
	movl	$20, %eax
	retq
# %bb.3:
.LBB66_71:
	movl	$30, %eax
	retq
.Lfunc_end66:
                                        # -- End function



