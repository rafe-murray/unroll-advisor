leal	(%r12,%rax), %r11d
movq	-48(%rbp), %rbx
addl	%eax, %ebx
vmovd	%ebx, %xmm2
vpinsrd	$1, %r11d, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm0, %xmm2, %xmm2
vmovlpd	%xmm2, -8(%rdi,%r10,8)
vmovhpd	%xmm2, -8(%r8,%r10,8)
movq	-72(%rbp), %rbx
leal	(%rbx,%rax), %ebx
vpxord	%xmm30, %xmm30, %xmm30
vcvtsi2sd	%ebx, %xmm30, %xmm2
vdivsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, -8(%r9,%r10,8)
vmovd	%r11d, %xmm2
vpinsrd	$1, %ebx, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm0, %xmm2, %xmm2
vmovlpd	%xmm2, (%rdi,%r10,8)
vmovhpd	%xmm2, (%r8,%r10,8)
addl	-88(%rbp), %eax
vpxord	%xmm30, %xmm30, %xmm30
vcvtsi2sd	%eax, %xmm30, %xmm2
vdivsd	%xmm1, %xmm2, %xmm2
vmovsd	%xmm2, (%r9,%r10,8)
addq	$2, %r10
movl	%r11d, %eax
cmpq	$1200, %r10
jne	LBB0_6
