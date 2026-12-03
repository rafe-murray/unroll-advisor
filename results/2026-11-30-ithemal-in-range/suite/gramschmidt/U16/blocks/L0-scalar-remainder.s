movl	%r14d, %r12d
imulq	$274877907, %r12, %r12
shrq	$38, %r12
imull	$1000, %r12d, %r13d
movl	%r14d, %r12d
subl	%r13d, %r12d
movl	%eax, %r13d
imulq	$274877907, %r13, %r13
shrq	$38, %r13
imull	$1000, %r13d, %r13d
movl	%eax, %ebx
subl	%r13d, %ebx
movl	%r11d, %r13d
imulq	$274877907, %r13, %r13
shrq	$38, %r13
imull	$1000, %r13d, %r13d
movl	%r11d, %r8d
subl	%r13d, %r8d
vcvtsi2sd	%r8d, %xmm31, %xmm26
vdivsd	%xmm0, %xmm26, %xmm26
vfmadd213sd	%xmm1, %xmm2, %xmm26
vmovsd	%xmm26, -16(%rdi,%r15,8)
vcvtsi2sd	%ebx, %xmm31, %xmm26
movq	$0, -16(%rsi,%r15,8)
vdivsd	%xmm0, %xmm26, %xmm26
vfmadd213sd	%xmm1, %xmm2, %xmm26
vmovsd	%xmm26, -8(%rdi,%r15,8)
movq	$0, -8(%rsi,%r15,8)
vcvtsi2sd	%r12d, %xmm31, %xmm26
vdivsd	%xmm0, %xmm26, %xmm26
vfmadd213sd	%xmm1, %xmm2, %xmm26
vmovsd	%xmm26, (%rdi,%r15,8)
movq	$0, (%rsi,%r15,8)
addq	$3, %r15
addl	%r9d, %r14d
addl	%r9d, %eax
addl	%r9d, %r11d
cmpq	$1200, %r15
jne	LBB0_3
