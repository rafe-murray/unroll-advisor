leal	(%r12,%rax), %r11d
movq	-48(%rbp), %rbx
addl	%eax, %ebx
vmovd	%ebx, %xmm26
vpinsrd	$1, %r11d, %xmm26, %xmm26
vcvtudq2pd	%xmm26, %xmm26
vdivpd	%xmm0, %xmm26, %xmm26
vmovlpd	%xmm26, -8(%rdi,%r10,8)
vmovhpd	%xmm26, -8(%r8,%r10,8)
movq	-56(%rbp), %rbx
leal	(%rbx,%rax), %ebx
vcvtsi2sd	%ebx, %xmm27, %xmm26
vdivsd	%xmm1, %xmm26, %xmm26
vmovsd	%xmm26, -8(%r9,%r10,8)
vmovd	%r11d, %xmm26
vpinsrd	$1, %ebx, %xmm26, %xmm26
vcvtudq2pd	%xmm26, %xmm26
vdivpd	%xmm0, %xmm26, %xmm26
vmovlpd	%xmm26, (%rdi,%r10,8)
vmovhpd	%xmm26, (%r8,%r10,8)
addl	-64(%rbp), %eax
vcvtsi2sd	%eax, %xmm27, %xmm26
vdivsd	%xmm1, %xmm26, %xmm26
vmovsd	%xmm26, (%r9,%r10,8)
addq	$2, %r10
movl	%r11d, %eax
cmpq	$1200, %r10
jne	LBB0_6
