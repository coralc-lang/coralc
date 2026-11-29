	.att_syntax
	.file "muvm"

	.text
	.globl	square                          # -- Begin function square
	.p2align	4
	.type	square,@function
square:                                 # @square
	.cfi_startproc
# %bb.0:
.LBB3_5:
	movq	%rdi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end3:
	.size	square, .Lfunc_end3-square
	.cfi_endproc
                                        # -- End function


	.text
	.globl	cube                            # -- Begin function cube
	.p2align	4
	.type	cube,@function
cube:                                   # @cube
	.cfi_startproc
# %bb.0:
.LBB8_10:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	imulq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end8:
	.size	cube, .Lfunc_end8-cube
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sum_to                          # -- Begin function sum_to
	.p2align	4
	.type	sum_to,@function
sum_to:                                 # @sum_to
	.cfi_startproc
# %bb.0:
.LBB14_16:
	xorl	%esi, %esi
	xorl	%r8d, %r8d
# %bb.1:
.LBB14_17:
	cmpq	%rdi, %rsi
	jl	.LBB14_18
# %bb.3:
.LBB14_19:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB14_18:
	leaq	(%r8,%rsi,1), %r9
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB14_17
.Lfunc_end14:
	.size	sum_to, .Lfunc_end14-sum_to
	.cfi_endproc
                                        # -- End function


	.text
	.globl	collatz                         # -- Begin function collatz
	.p2align	4
	.type	collatz,@function
collatz:                                # @collatz
	.cfi_startproc
# %bb.0:
.LBB31_33:
	movq	%rdi, %r8
	xorl	%esi, %esi
# %bb.1:
.LBB31_34:
	cmpq	$1, %r8
	je	.LBB31_36
# %bb.2:
.LBB31_35:
	movq	%r8, %rax
	andq	$1, %rax
	movq	%r8, %r9
	shr	$1, %r9
	imulq	$3, %r8
	leaq	1(%r8), %rcx
	cmpq	$1, %rax
	sete	%r8b
	movzbl	%r8b, %r8d
	movq	%r9, %rax
	movq	%rcx, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
	leaq	1(%rsi), %r9
	movq	%rax, %r8
	movq	%r9, %rsi
	jmp	.LBB31_34
# %bb.3:
.LBB31_36:
	movq	%rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end31:
	.size	collatz, .Lfunc_end31-collatz
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fib                             # -- Begin function fib
	.p2align	4
	.type	fib,@function
fib:                                    # @fib
	.cfi_startproc
# %bb.0:
.LBB51_53:
	xorl	%esi, %esi
	xorl	%r9d, %r9d
	movq	$1, %r8
# %bb.1:
.LBB51_54:
	cmpq	%rdi, %rsi
	jl	.LBB51_55
# %bb.3:
.LBB51_56:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB51_55:
	leaq	(%r9,%r8,1), %rax
	leaq	1(%rsi), %r9
	movq	%r9, %rsi
	movq	%r8, %r10
	movq	%r10, %r9
	movq	%rax, %r8
	jmp	.LBB51_54
.Lfunc_end51:
	.size	fib, .Lfunc_end51-fib
	.cfi_endproc
                                        # -- End function


	.text
	.globl	sum_squares_range               # -- Begin function sum_squares_range
	.p2align	4
	.type	sum_squares_range,@function
sum_squares_range:                      # @sum_squares_range
	.cfi_startproc
# %bb.0:
.LBB67_70:
	movq	%rdi, %r8
	xorl	%r9d, %r9d
# %bb.1:
.LBB67_71:
	cmpq	%rsi, %r8
	jl	.LBB67_72
# %bb.3:
.LBB67_73:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB67_72:
	movq	%r8, %rcx
	imulq	%r8, %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB67_71
.Lfunc_end67:
	.size	sum_squares_range, .Lfunc_end67-sum_squares_range
	.cfi_endproc
                                        # -- End function


	.text
	.globl	fact                            # -- Begin function fact
	.p2align	4
	.type	fact,@function
fact:                                   # @fact
	.cfi_startproc
# %bb.0:
.LBB84_86:
	movq	$1, %rsi
	movq	$1, %r8
# %bb.1:
.LBB84_87:
	cmpq	%rdi, %rsi
	jle	.LBB84_88
# %bb.3:
.LBB84_89:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB84_88:
	movq	%r8, %r9
	imulq	%rsi, %r9
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB84_87
.Lfunc_end84:
	.size	fact, .Lfunc_end84-fact
	.cfi_endproc
                                        # -- End function


	.text
	.globl	gcd                             # -- Begin function gcd
	.p2align	4
	.type	gcd,@function
gcd:                                    # @gcd
	.cfi_startproc
# %bb.0:
.LBB99_102:
	movq	%rdi, %r8
	movq	%rsi, %r9
# %bb.1:
.LBB99_103:
	testq	%r9, %r9
	je	.LBB99_105
# %bb.2:
.LBB99_104:
	movq	%r8, %rax
	cqo
	movq	%r9, %r10
	idivq	%r10
	movq	%rdx, %rax
	movq	%r9, %r10
	movq	%r10, %r8
	movq	%rax, %r9
	jmp	.LBB99_103
# %bb.3:
.LBB99_105:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end99:
	.size	gcd, .Lfunc_end99-gcd
	.cfi_endproc
                                        # -- End function


	.text
	.globl	count_bits                      # -- Begin function count_bits
	.p2align	4
	.type	count_bits,@function
count_bits:                             # @count_bits
	.cfi_startproc
# %bb.0:
.LBB114_116:
	movq	%rdi, %rsi
	xorl	%r8d, %r8d
# %bb.1:
.LBB114_117:
	testq	%rsi, %rsi
	je	.LBB114_119
# %bb.2:
.LBB114_118:
	movq	%rsi, %rax
	andq	$1, %rax
	leaq	(%r8,%rax,1), %r9
	movq	%rsi, %r8
	shr	$1, %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB114_117
# %bb.3:
.LBB114_119:
	movq	%r8, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end114:
	.size	count_bits, .Lfunc_end114-count_bits
	.cfi_endproc
                                        # -- End function


	.text
	.globl	poly                            # -- Begin function poly
	.p2align	4
	.type	poly,@function
poly:                                   # @poly
	.cfi_startproc
# %bb.0:
.LBB130_132:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	$2, %r8
	imulq	%rdi, %r8
	addq	%r8, %rsi
	addq	$1, %rsi
	movq	%rdi, %r9
	imulq	%rdi, %r9
	movq	$2, %r8
	imulq	%rdi, %r8
	addq	%r8, %r9
	addq	$1, %r9
	leaq	(%rsi,%r9,1), %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end130:
	.size	poly, .Lfunc_end130-poly
	.cfi_endproc
                                        # -- End function


	.text
	.globl	invar_loop                      # -- Begin function invar_loop
	.p2align	4
	.type	invar_loop,@function
invar_loop:                             # @invar_loop
	.cfi_startproc
# %bb.0:
.LBB144_147:
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB144_148:
	cmpq	%rdi, %r8
	jl	.LBB144_149
# %bb.3:
.LBB144_150:
	movq	%r9, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.2:
.LBB144_149:
	imulq	$7, %rsi, %rcx
	leaq	(%r9,%rcx,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB144_148
.Lfunc_end144:
	.size	invar_loop, .Lfunc_end144-invar_loop
	.cfi_endproc
                                        # -- End function


	.text
	.globl	big_switch                      # -- Begin function big_switch
	.p2align	4
	.type	big_switch,@function
big_switch:                             # @big_switch
	.cfi_startproc
# %bb.0:
.LBB162_164:
	testq	%rdi, %rdi
	je	.LBB162_174
# %bb.1:
.LBB162_165:
	cmpq	$1, %rdi
	je	.LBB162_175
# %bb.2:
.LBB162_166:
	cmpq	$2, %rdi
	je	.LBB162_176
# %bb.3:
.LBB162_167:
	cmpq	$3, %rdi
	je	.LBB162_177
# %bb.4:
.LBB162_168:
	cmpq	$4, %rdi
	je	.LBB162_178
# %bb.5:
.LBB162_169:
	cmpq	$5, %rdi
	je	.LBB162_179
# %bb.6:
.LBB162_170:
	cmpq	$6, %rdi
	je	.LBB162_180
# %bb.7:
.LBB162_171:
	cmpq	$7, %rdi
	je	.LBB162_181
# %bb.8:
.LBB162_172:
	cmpq	$8, %rdi
	je	.LBB162_182
# %bb.9:
.LBB162_173:
	cmpq	$9, %rdi
	je	.LBB162_183
# %bb.20:
.LBB162_184:
	movq	$1024, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.10:
.LBB162_174:
	movq	$1, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.11:
.LBB162_175:
	movq	$2, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.12:
.LBB162_176:
	movq	$4, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.13:
.LBB162_177:
	movq	$8, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.14:
.LBB162_178:
	movq	$16, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.15:
.LBB162_179:
	movq	$32, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.16:
.LBB162_180:
	movq	$64, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.17:
.LBB162_181:
	movq	$128, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.18:
.LBB162_182:
	movq	$256, %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.19:
.LBB162_183:
	movq	$512, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end162:
	.size	big_switch, .Lfunc_end162-big_switch
	.cfi_endproc
                                        # -- End function


	.text
	.globl	const_chain                     # -- Begin function const_chain
	.p2align	4
	.type	const_chain,@function
const_chain:                            # @const_chain
	.cfi_startproc
# %bb.0:
.LBB228_229:
	movq	$1, %rdi
	addq	$2, %rdi
	leaq	(%rdi,%rdi,2), %rsi
	movq	$4, %rdi
	imulq	$5, %rdi
	addq	%rdi, %rsi
	addq	$6, %rsi
	imulq	$7, %rsi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end228:
	.size	const_chain, .Lfunc_end228-const_chain
	.cfi_endproc
                                        # -- End function


	.text
	.globl	redundant                       # -- Begin function redundant
	.p2align	4
	.type	redundant,@function
redundant:                              # @redundant
	.cfi_startproc
# %bb.0:
.LBB237_239:
	movq	%rdi, %rsi
	xorq	%rdi, %rsi
	cmpq	$1, %rsi
	sete	%sil
	movzbl	%sil, %esi
	movq	$42, %rax
	movq	$999, %r11
	testq	%rsi, %rsi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end237:
	.size	redundant, .Lfunc_end237-redundant
	.cfi_endproc
                                        # -- End function


	.text
	.globl	xor_self                        # -- Begin function xor_self
	.p2align	4
	.type	xor_self,@function
xor_self:                               # @xor_self
	.cfi_startproc
# %bb.0:
.LBB246_248:
	movq	%rdi, %rax
	xorq	%rdi, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end246:
	.size	xor_self, .Lfunc_end246-xor_self
	.cfi_endproc
                                        # -- End function


	.text
	.globl	select_real                     # -- Begin function select_real
	.p2align	4
	.type	select_real,@function
select_real:                            # @select_real
	.cfi_startproc
# %bb.0:
.LBB251_254:
	cmpq	%rsi, %rdi
	setg	%r8b
	movzbl	%r8b, %r8d
	movq	%rsi, %rax
	movq	%rdi, %r11
	testq	%r8, %r8
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end251:
	.size	select_real, .Lfunc_end251-select_real
	.cfi_endproc
                                        # -- End function


	.text
	.globl	phi_const_combo                 # -- Begin function phi_const_combo
	.p2align	4
	.type	phi_const_combo,@function
phi_const_combo:                        # @phi_const_combo
	.cfi_startproc
# %bb.0:
.LBB258_261:
	cmpq	%rsi, %rdi
	jg	.LBB258_262
# %bb.2:
.LBB258_263:
	movq	$200, %rdi
# %bb.3:
.LBB258_264:
	leaq	1(%rdi), %rax
	.cfi_def_cfa %rsp, 8
	retq
# %bb.1:
.LBB258_262:
	movq	$100, %rdi
	jmp	.LBB258_264
.Lfunc_end258:
	.size	phi_const_combo, .Lfunc_end258-phi_const_combo
	.cfi_endproc
                                        # -- End function


	.text
	.globl	same_pick                       # -- Begin function same_pick
	.p2align	4
	.type	same_pick,@function
same_pick:                              # @same_pick
	.cfi_startproc
	movq	%rdx, %r8
# %bb.0:
.LBB274_278:
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end274:
	.size	same_pick, .Lfunc_end274-same_pick
	.cfi_endproc
                                        # -- End function


	.text
	.globl	select_same                     # -- Begin function select_same
	.p2align	4
	.type	select_same,@function
select_same:                            # @select_same
	.cfi_startproc
# %bb.0:
.LBB281_284:
	movq	%rsi, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end281:
	.size	select_same, .Lfunc_end281-select_same
	.cfi_endproc
                                        # -- End function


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
	subq	$104, %rsp
# %bb.0:
.LBB287_288:
	movq	g(%rip), %r13
	movq	%r13, %rdi
	call	square
	movq	%rax, %rbx
	movq	%r13, %rdi
	call	cube
	movq	%rax, %r12
	movq	$8, %rdi
	call	sum_to
	movq	%rax, %r13
	movq	$10, %rdi
	call	fib
	movq	%rax, %r14
	movq	$1, %rdi
	movq	$8, %rsi
	call	sum_squares_range
	movq	%rax, %r15
	movq	$5, %rdi
	call	fact
	movq	%rax, -48(%rbp)
	movq	$1071, %rdi
	movq	$462, %rsi
	call	gcd
	movq	%rax, -56(%rbp)
	movq	$12345, %rdi
	call	count_bits
	movq	%rax, -64(%rbp)
	movq	$3, %rdi
	call	poly
	movq	%rax, -72(%rbp)
	movq	$4, %rdi
	movq	$5, %rsi
	call	invar_loop
	movq	%rax, -80(%rbp)
	movq	$7, %rdi
	call	big_switch
	movq	%rax, -88(%rbp)
	call	const_chain
	movq	%rax, -96(%rbp)
	movq	$9, %rdi
	call	redundant
	movq	%rax, -104(%rbp)
	movq	$123, %rdi
	call	xor_self
	movq	%rax, -112(%rbp)
	movq	$10, %rdi
	movq	$20, %rsi
	call	select_real
	movq	%rax, -120(%rbp)
	movq	$1, %rdi
	movq	$7, %rsi
	movq	$9, %rdx
	call	same_pick
	movq	%rax, -128(%rbp)
	xorl	%edi, %edi
	movq	$99, %rsi
	call	select_same
	movq	%rax, -136(%rbp)
	movq	$3, %rdi
	movq	$5, %rsi
	call	phi_const_combo
	movq	%rax, %rdi
	movq	%rbx, %rsi
	addq	%r12, %rsi
	addq	%r13, %rsi
	addq	%r14, %rsi
	addq	%r15, %rsi
	addq	-48(%rbp), %rsi
	addq	-56(%rbp), %rsi
	addq	-64(%rbp), %rsi
	addq	-72(%rbp), %rsi
	addq	-80(%rbp), %rsi
	addq	-88(%rbp), %rsi
	addq	-96(%rbp), %rsi
	addq	-104(%rbp), %rsi
	addq	-112(%rbp), %rsi
	addq	-120(%rbp), %rsi
	addq	-128(%rbp), %rsi
	addq	-136(%rbp), %rsi
	addq	%rdi, %rsi
	movq	%rsi, %rdi
	andq	$255, %rdi
	movl	%edi, %eax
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
.Lfunc_end287:
	.size	main, .Lfunc_end287-main
	.cfi_endproc
                                        # -- End function


	.section	.data
	.p2align	3, 0x0
	.type	g,@object
	.globl	g
g:
	.quad 3
	.size	g, .-g


	.ident	"muvm"
	.section	".note.GNU-stack","",@progbits

