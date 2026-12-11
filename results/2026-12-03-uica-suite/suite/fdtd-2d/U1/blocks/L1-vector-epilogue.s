leal	(%rdi,%rbx), %r12d
leal	(%rcx,%rbx), %r14d
vmovd	%r14d, %xmm9
vpinsrd	$1, %r12d, %xmm9, %xmm9
vcvtudq2pd	%xmm9, %xmm9
vdivpd	%xmm0, %xmm9, %xmm9
vmovlpd	%xmm9, -8(%r8,%r11,8)
vmovhpd	%xmm9, -8(%r9,%r11,8)
leal	(%rdx,%rbx), %r14d
vcvtsi2sd	%r14d, %xmm15, %xmm9
vdivsd	%xmm1, %xmm9, %xmm9
vmovsd	%xmm9, -8(%r10,%r11,8)
vmovd	%r12d, %xmm9
vpinsrd	$1, %r14d, %xmm9, %xmm9
vcvtudq2pd	%xmm9, %xmm9
vdivpd	%xmm0, %xmm9, %xmm9
vmovlpd	%xmm9, (%r8,%r11,8)
vmovhpd	%xmm9, (%r9,%r11,8)
addl	%esi, %ebx
vcvtsi2sd	%ebx, %xmm15, %xmm9
vdivsd	%xmm1, %xmm9, %xmm9
vmovsd	%xmm9, (%r10,%r11,8)
addq	$2, %r11
movl	%r12d, %ebx
cmpq	$1201, %r11
jne	LBB0_5
