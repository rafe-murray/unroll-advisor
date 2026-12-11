movl	%ebx, %r14d
imulq	$274877907, %r14, %r14
shrq	$38, %r14
imull	$1000, %r14d, %r15d
movl	%ebx, %r14d
subl	%r15d, %r14d
movl	%r11d, %r15d
imulq	$274877907, %r15, %r15
shrq	$38, %r15
imull	$1000, %r15d, %r15d
movl	%r11d, %r12d
subl	%r15d, %r12d
movl	%r10d, %r15d
imulq	$274877907, %r15, %r15
shrq	$38, %r15
imull	$1000, %r15d, %r15d
movl	%r10d, %r13d
subl	%r15d, %r13d
vcvtsi2sd	%r13d, %xmm31, %xmm11
vdivsd	%xmm0, %xmm11, %xmm11
vfmadd213sd	%xmm1, %xmm2, %xmm11
vmovsd	%xmm11, -16(%rsi,%r9,8)
vcvtsi2sd	%r12d, %xmm31, %xmm11
movq	$0, -16(%rdi,%r9,8)
vdivsd	%xmm0, %xmm11, %xmm11
vfmadd213sd	%xmm1, %xmm2, %xmm11
vmovsd	%xmm11, -8(%rsi,%r9,8)
movq	$0, -8(%rdi,%r9,8)
vcvtsi2sd	%r14d, %xmm31, %xmm11
vdivsd	%xmm0, %xmm11, %xmm11
vfmadd213sd	%xmm1, %xmm2, %xmm11
vmovsd	%xmm11, (%rsi,%r9,8)
movq	$0, (%rdi,%r9,8)
addq	$3, %r9
addl	%edx, %ebx
addl	%edx, %r11d
addl	%edx, %r10d
cmpq	$1202, %r9
jne	LBB0_3
