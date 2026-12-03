movl	%r12d, %r8d
imulq	$1374389535, %r8, %r8
shrq	$37, %r8
imull	$100, %r8d, %r9d
movl	96(%rsp), %r8d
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
movq	32(%rsp), %r11
subl	%r10d, %r11d
addl	%r13d, %r11d
vmovd	%r11d, %xmm1
vpinsrd	$1, %r14d, %xmm1, %xmm1
addl	%r13d, %r8d
vmovd	%r8d, %xmm2
vpinsrd	$1, %r9d, %xmm2, %xmm2
vcvtdq2pd	%xmm1, %xmm1
vdivpd	%xmm0, %xmm1, %xmm1
vmovlpd	%xmm1, -8(%rsi,%r13,8)
vmovhpd	%xmm1, -8(%rdi,%r13,8)
vcvtdq2pd	%xmm2, %xmm1
vdivpd	%xmm0, %xmm1, %xmm1
vmovlpd	%xmm1, (%rsi,%r13,8)
vmovhpd	%xmm1, (%rdi,%r13,8)
addq	$2, %r13
addl	$2, %r12d
addl	$-2, %r15d
addl	$-2, %eax
addl	$2, %ebx
cmpq	$1200, %r13
jne	LBB0_3
