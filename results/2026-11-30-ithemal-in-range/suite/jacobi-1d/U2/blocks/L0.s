vpaddd	%xmm1, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm2, %ymm7, %ymm7
vmovupd	%ymm7, -32(%rbx,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm2, %ymm7, %ymm7
vmovupd	%ymm7, -32(%r14,%rax,8)
vpaddd	%xmm4, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm2, %ymm7, %ymm7
vmovupd	%ymm7, (%rbx,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm2, %ymm7, %ymm7
vmovupd	%ymm7, (%r14,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm0
addq	$8, %rax
cmpq	$2004, %rax
jne	LBB0_2
