movl	%r12d, %r8d
imulq	$1374389535, %r8, %r8
shrq	$37, %r8
imull	$100, %r8d, %r9d
movl	-64(%rbp), %r8d
subl	%r9d, %r8d
movl	%r15d, %r9d
imulq	$1374389535, %r9, %r9
shrq	$37, %r9
imull	$100, %r9d, %r10d
movl	%r15d, %r9d
subl	%r10d, %r9d
movl	%eax, %r10d
imulq	$1374389535, %r10, %r10
shrq	$37, %r10
imull	$100, %r10d, %r10d
movl	%eax, %r14d
subl	%r10d, %r14d
movl	%ebx, %r10d
imulq	$1374389535, %r10, %r10
shrq	$37, %r10
imull	$100, %r10d, %r10d
movq	-48(%rbp), %r11
subl	%r10d, %r11d
addl	%r13d, %r11d
vmovd	%r11d, %xmm9
vpinsrd	$1, %r14d, %xmm9, %xmm9
addl	%r13d, %r8d
vmovd	%r8d, %xmm10
vpinsrd	$1, %r9d, %xmm10, %xmm10
vcvtdq2pd	%xmm9, %xmm9
vdivpd	%xmm0, %xmm9, %xmm9
vmovlpd	%xmm9, -8(%rsi,%r13,8)
vmovhpd	%xmm9, -8(%rdi,%r13,8)
vcvtdq2pd	%xmm10, %xmm9
vdivpd	%xmm0, %xmm9, %xmm9
vmovlpd	%xmm9, (%rsi,%r13,8)
vmovhpd	%xmm9, (%rdi,%r13,8)
addq	$2, %r13
addl	$2, %r12d
addl	$-2, %r15d
addl	$-2, %eax
addl	$2, %ebx
cmpq	$1200, %r13
jne	LBB0_3
