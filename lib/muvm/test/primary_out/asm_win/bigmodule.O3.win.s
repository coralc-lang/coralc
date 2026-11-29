	.text
	.globl	square                          # -- Begin function square
	.p2align	4
	.def	square; .scl 2; .type 32; .endef
square:                                 # @square
	movq	%rcx, %rdi
# %bb.0:
.LBB3_5:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end3:
                                        # -- End function


	.text
	.globl	cube                            # -- Begin function cube
	.p2align	4
	.def	cube; .scl 2; .type 32; .endef
cube:                                   # @cube
	movq	%rcx, %rdi
# %bb.0:
.LBB8_10:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	imulq	%rdi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end8:
                                        # -- End function


	.text
	.globl	sum_to                          # -- Begin function sum_to
	.p2align	4
	.def	sum_to; .scl 2; .type 32; .endef
sum_to:                                 # @sum_to
	movq	%rcx, %rdi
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
	retq
# %bb.2:
.LBB14_18:
	leaq	(%rsi,%r8,1), %r9
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB14_17
.Lfunc_end14:
                                        # -- End function


	.text
	.globl	collatz                         # -- Begin function collatz
	.p2align	4
	.def	collatz; .scl 2; .type 32; .endef
collatz:                                # @collatz
	movq	%rcx, %rdi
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
	retq
.Lfunc_end31:
                                        # -- End function


	.text
	.globl	fib                             # -- Begin function fib
	.p2align	4
	.def	fib; .scl 2; .type 32; .endef
fib:                                    # @fib
	movq	%rcx, %rdi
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
                                        # -- End function


	.text
	.globl	sum_squares_range               # -- Begin function sum_squares_range
	.p2align	4
	.def	sum_squares_range; .scl 2; .type 32; .endef
sum_squares_range:                      # @sum_squares_range
	movq	%rcx, %rdi
	movq	%rdx, %rsi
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
                                        # -- End function


	.text
	.globl	fact                            # -- Begin function fact
	.p2align	4
	.def	fact; .scl 2; .type 32; .endef
fact:                                   # @fact
	movq	%rcx, %rdi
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
	retq
# %bb.2:
.LBB84_88:
	movq	%rsi, %r9
	imulq	%r8, %r9
	leaq	1(%rsi), %r8
	movq	%r8, %rsi
	movq	%r9, %r8
	jmp	.LBB84_87
.Lfunc_end84:
                                        # -- End function


	.text
	.globl	gcd                             # -- Begin function gcd
	.p2align	4
	.def	gcd; .scl 2; .type 32; .endef
gcd:                                    # @gcd
	movq	%rcx, %rdi
	movq	%rdx, %rsi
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
	retq
.Lfunc_end99:
                                        # -- End function


	.text
	.globl	count_bits                      # -- Begin function count_bits
	.p2align	4
	.def	count_bits; .scl 2; .type 32; .endef
count_bits:                             # @count_bits
	movq	%rcx, %rdi
# %bb.0:
.LBB114_116:
	movq	%rdi, %rsi
	popcntq	%rsi, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end114:
                                        # -- End function


	.text
	.globl	poly                            # -- Begin function poly
	.p2align	4
	.def	poly; .scl 2; .type 32; .endef
poly:                                   # @poly
	movq	%rcx, %rdi
# %bb.0:
.LBB130_132:
	movq	%rdi, %rsi
	imulq	%rdi, %rsi
	shl	$1, %rdi
	addq	%rdi, %rsi
	addq	$1, %rsi
	shl	$1, %rsi
	movq	%rsi, %rax
	retq
.Lfunc_end130:
                                        # -- End function


	.text
	.globl	invar_loop                      # -- Begin function invar_loop
	.p2align	4
	.def	invar_loop; .scl 2; .type 32; .endef
invar_loop:                             # @invar_loop
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB144_147:
	imulq	$7, %rsi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
# %bb.1:
.LBB144_148:
	cmpq	%rdi, %r8
	jl	.LBB144_149
# %bb.3:
.LBB144_150:
	movq	%r9, %rax
	retq
# %bb.2:
.LBB144_149:
	leaq	(%r9,%rsi,1), %rax
	leaq	1(%r8), %r9
	movq	%r9, %r8
	movq	%rax, %r9
	jmp	.LBB144_148
.Lfunc_end144:
                                        # -- End function


	.text
	.globl	big_switch                      # -- Begin function big_switch
	.p2align	4
	.def	big_switch; .scl 2; .type 32; .endef
big_switch:                             # @big_switch
	movq	%rcx, %rdi
# %bb.0:
.LBB162_164:
	movq	%rdi, %r10
	cmpq	$9, %r10
	ja	.LBB162_184
	leaq	.LJTI162_579(%rip), %r11
	movslq	(%r11,%r10,4), %r10
	addq	%r11, %r10
	jmp	*%r10
	.section	.rdata, "dr"
	.p2align	2
.LJTI162_579:
	.long .LBB162_174-.LJTI162_579
	.long .LBB162_175-.LJTI162_579
	.long .LBB162_176-.LJTI162_579
	.long .LBB162_177-.LJTI162_579
	.long .LBB162_178-.LJTI162_579
	.long .LBB162_179-.LJTI162_579
	.long .LBB162_180-.LJTI162_579
	.long .LBB162_181-.LJTI162_579
	.long .LBB162_182-.LJTI162_579
	.long .LBB162_183-.LJTI162_579
	.text
# %bb.11:
.LBB162_184:
	movq	$1024, %rax
	retq
# %bb.1:
.LBB162_174:
	movq	$1, %rax
	retq
# %bb.2:
.LBB162_175:
	movq	$2, %rax
	retq
# %bb.3:
.LBB162_176:
	movq	$4, %rax
	retq
# %bb.4:
.LBB162_177:
	movq	$8, %rax
	retq
# %bb.5:
.LBB162_178:
	movq	$16, %rax
	retq
# %bb.6:
.LBB162_179:
	movq	$32, %rax
	retq
# %bb.7:
.LBB162_180:
	movq	$64, %rax
	retq
# %bb.8:
.LBB162_181:
	movq	$128, %rax
	retq
# %bb.9:
.LBB162_182:
	movq	$256, %rax
	retq
# %bb.10:
.LBB162_183:
	movq	$512, %rax
	retq
.Lfunc_end162:
                                        # -- End function


	.text
	.globl	const_chain                     # -- Begin function const_chain
	.p2align	4
	.def	const_chain; .scl 2; .type 32; .endef
const_chain:                            # @const_chain
# %bb.0:
.LBB228_229:
	movq	$245, %rax
	retq
.Lfunc_end228:
                                        # -- End function


	.text
	.globl	redundant                       # -- Begin function redundant
	.p2align	4
	.def	redundant; .scl 2; .type 32; .endef
redundant:                              # @redundant
# %bb.0:
.LBB237_239:
	movq	$42, %rax
	retq
.Lfunc_end237:
                                        # -- End function


	.text
	.globl	xor_self                        # -- Begin function xor_self
	.p2align	4
	.def	xor_self; .scl 2; .type 32; .endef
xor_self:                               # @xor_self
# %bb.0:
.LBB246_248:
	xorl	%eax, %eax
	retq
.Lfunc_end246:
                                        # -- End function


	.text
	.globl	select_real                     # -- Begin function select_real
	.p2align	4
	.def	select_real; .scl 2; .type 32; .endef
select_real:                            # @select_real
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB251_254:
	movq	%rdi, %rax
	movq	%rsi, %r11
	cmpq	%r11, %rax
	cmovl	%r11, %rax
	retq
.Lfunc_end251:
                                        # -- End function


	.text
	.globl	phi_const_combo                 # -- Begin function phi_const_combo
	.p2align	4
	.def	phi_const_combo; .scl 2; .type 32; .endef
phi_const_combo:                        # @phi_const_combo
	movq	%rcx, %rdi
	movq	%rdx, %rsi
# %bb.0:
.LBB258_261:
	cmpq	%rsi, %rdi
	jle	.LBB258_263
	movq	$100, %rdi
	jmp	.LBB258_264
# %bb.1:
.LBB258_263:
	movq	$200, %rdi
# %bb.2:
.LBB258_264:
	addq	$1, %rdi
	movq	%rdi, %rax
	retq
.Lfunc_end258:
                                        # -- End function


	.text
	.globl	same_pick                       # -- Begin function same_pick
	.p2align	4
	.def	same_pick; .scl 2; .type 32; .endef
same_pick:                              # @same_pick
	movl	%ecx, %edi
	movq	%rdx, %rsi
# %bb.0:
.LBB274_278:
	movq	%r8, %rax
	movq	%rsi, %r11
	testq	%rdi, %rdi
	cmovne	%r11, %rax
	retq
.Lfunc_end274:
                                        # -- End function


	.text
	.globl	select_same                     # -- Begin function select_same
	.p2align	4
	.def	select_same; .scl 2; .type 32; .endef
select_same:                            # @select_same
	movq	%rdx, %rdi
# %bb.0:
.LBB281_284:
	movq	%rdi, %rax
	retq
.Lfunc_end281:
                                        # -- End function


	.text
	.globl	main                            # -- Begin function main
	.p2align	4
	.def	main; .scl 2; .type 32; .endef
main:                                   # @main
	pushq	%rbx
	pushq	%r12
	pushq	%r13
# %bb.0:
.LBB287_288:
	movq	g(%rip), %rsi
	movq	%rsi, %rbx
	imulq	%rsi, %rbx
	movq	%rsi, %r12
	imulq	%rbx, %r12
	movq	$1071, %r13
	movq	$462, %rdi
# %bb.1:
.LBB287_425:
	testq	%rdi, %rdi
	je	.LBB287_472
# %bb.2:
.LBB287_426:
	movq	%r13, %rax
	cqo
	movq	%rdi, %r10
	idivq	%r10
	movq	%rdx, %r8
	movq	%rdi, %r10
	movq	%r10, %r13
	movq	%r8, %rdi
	jmp	.LBB287_425
# %bb.3:
.LBB287_472:
	subq	$32, %rsp
	movq	$7, %rcx
	call	big_switch
	addq	$32, %rsp
	movq	%rax, %rdi
	movq	%rbx, %rsi
	addq	%r12, %rsi
	addq	$28, %rsi
	addq	$55, %rsi
	addq	$140, %rsi
	addq	$120, %rsi
	addq	%r13, %rsi
	addq	$6, %rsi
	addq	$32, %rsi
	addq	$140, %rsi
	addq	%rsi, %rdi
	addq	$245, %rdi
	addq	$42, %rdi
	addq	$20, %rdi
	addq	$7, %rdi
	addq	$99, %rdi
	addq	$201, %rdi
	andq	$255, %rdi
	movl	%edi, %eax
	popq	%r13
	popq	%r12
	popq	%rbx
	retq
.Lfunc_end287:
                                        # -- End function


	.section	.data, "aw"
	.p2align	3, 0x0
	.globl	g
g:
	.quad 3


