movq	$0, (%r14,%rax,8)
movq	$0, (%r12,%rax,8)
leal	1(%rax), %ecx
vcvtsi2sd	%ecx, %xmm15, %xmm3
vdivsd	%xmm0, %xmm3, %xmm3
vmulsd	%xmm1, %xmm3, %xmm3
vaddsd	%xmm2, %xmm3, %xmm3
vmovsd	%xmm3, (%rbx,%rax,8)
movq	$0, 8(%r14,%rax,8)
movq	$0, 8(%r12,%rax,8)
leal	2(%rax), %ecx
vcvtsi2sd	%ecx, %xmm15, %xmm3
vdivsd	%xmm0, %xmm3, %xmm3
vmulsd	%xmm1, %xmm3, %xmm3
vaddsd	%xmm2, %xmm3, %xmm3
vmovsd	%xmm3, 8(%rbx,%rax,8)
movq	$0, 16(%r14,%rax,8)
leal	3(%rax), %ecx
vcvtsi2sd	%ecx, %xmm15, %xmm3
movq	$0, 16(%r12,%rax,8)
vdivsd	%xmm0, %xmm3, %xmm3
vmulsd	%xmm1, %xmm3, %xmm3
vaddsd	%xmm2, %xmm3, %xmm3
vmovsd	%xmm3, 16(%rbx,%rax,8)
movq	$0, 24(%r14,%rax,8)
movq	$0, 24(%r12,%rax,8)
leaq	4(%rax), %rcx
vcvtsi2sd	%ecx, %xmm15, %xmm3
vdivsd	%xmm0, %xmm3, %xmm3
vmulsd	%xmm1, %xmm3, %xmm3
vaddsd	%xmm2, %xmm3, %xmm3
vmovsd	%xmm3, 24(%rbx,%rax,8)
movq	%rcx, %rax
cmpq	$2000, %rcx
jne	LBB0_5
