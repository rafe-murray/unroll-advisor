leal	(%r12,%rax), %r11d
movq	-48(%rbp), %r14
addl	%eax, %r14d
vmovd	%r14d, %xmm12
vpinsrd	$1, %r11d, %xmm12, %xmm12
vcvtudq2pd	%xmm12, %xmm12
vdivpd	%xmm0, %xmm12, %xmm12
vmovlpd	%xmm12, -8(%rdi,%r10,8)
vmovhpd	%xmm12, -8(%r8,%r10,8)
movq	-64(%rbp), %r14
leal	(%r14,%rax), %r14d
vcvtsi2sd	%r14d, %xmm31, %xmm12
vdivsd	%xmm1, %xmm12, %xmm12
vmovsd	%xmm12, -8(%r9,%r10,8)
vmovd	%r11d, %xmm12
vpinsrd	$1, %r14d, %xmm12, %xmm12
vcvtudq2pd	%xmm12, %xmm12
vdivpd	%xmm0, %xmm12, %xmm12
vmovlpd	%xmm12, (%rdi,%r10,8)
vmovhpd	%xmm12, (%r8,%r10,8)
addl	%ebx, %eax
vcvtsi2sd	%eax, %xmm31, %xmm12
vdivsd	%xmm1, %xmm12, %xmm12
vmovsd	%xmm12, (%r9,%r10,8)
addq	$2, %r10
movl	%r11d, %eax
cmpq	$1200, %r10
jne	LBB0_6
