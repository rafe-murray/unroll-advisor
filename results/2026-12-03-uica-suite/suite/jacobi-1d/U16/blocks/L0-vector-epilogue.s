vpbroadcastd	%eax, %xmm2
vpor	%xmm0, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm1, %xmm2, %xmm2
vmovlpd	%xmm2, (%rbx,%rax,8)
vmovhpd	%xmm2, (%r14,%rax,8)
leal	1(%rax), %ecx
vpbroadcastd	%ecx, %xmm2
vpaddd	%xmm0, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm1, %xmm2, %xmm2
vmovlpd	%xmm2, 8(%rbx,%rax,8)
vmovhpd	%xmm2, 8(%r14,%rax,8)
leal	2(%rax), %ecx
vpbroadcastd	%ecx, %xmm2
vpaddd	%xmm0, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm1, %xmm2, %xmm2
vmovlpd	%xmm2, 16(%rbx,%rax,8)
vmovhpd	%xmm2, 16(%r14,%rax,8)
leal	3(%rax), %ecx
vpbroadcastd	%ecx, %xmm2
vpaddd	%xmm0, %xmm2, %xmm2
vcvtudq2pd	%xmm2, %xmm2
vdivpd	%xmm1, %xmm2, %xmm2
vmovlpd	%xmm2, 24(%rbx,%rax,8)
vmovhpd	%xmm2, 24(%r14,%rax,8)
addq	$4, %rax
cmpq	$2000, %rax
jne	LBB0_5
