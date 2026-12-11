leal	(%r12,%rax), %r11d
movq	-48(%rbp), %rbx
addl	%eax, %ebx
vmovd	%ebx, %xmm18
vpinsrd	$1, %r11d, %xmm18, %xmm18
vcvtudq2pd	%xmm18, %xmm18
vdivpd	%xmm0, %xmm18, %xmm18
vmovlpd	%xmm18, -8(%rdi,%r10,8)
vmovhpd	%xmm18, -8(%r8,%r10,8)
movq	-56(%rbp), %rbx
leal	(%rbx,%rax), %ebx
vcvtsi2sd	%ebx, %xmm31, %xmm18
vdivsd	%xmm1, %xmm18, %xmm18
vmovsd	%xmm18, -8(%r9,%r10,8)
vmovd	%r11d, %xmm18
vpinsrd	$1, %ebx, %xmm18, %xmm18
vcvtudq2pd	%xmm18, %xmm18
vdivpd	%xmm0, %xmm18, %xmm18
vmovlpd	%xmm18, (%rdi,%r10,8)
vmovhpd	%xmm18, (%r8,%r10,8)
addl	-64(%rbp), %eax
vcvtsi2sd	%eax, %xmm31, %xmm18
vdivsd	%xmm1, %xmm18, %xmm18
vmovsd	%xmm18, (%r9,%r10,8)
addq	$2, %r10
movl	%r11d, %eax
cmpq	$1200, %r10
jne	LBB0_6
