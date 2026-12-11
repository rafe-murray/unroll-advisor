vpaddd	%xmm1, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -96(%rbx,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -96(%r15,%rax,8)
vpaddd	%xmm4, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -64(%rbx,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -64(%r15,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -32(%rbx,%rax,8)
vpaddd	%xmm7, %xmm0, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, -32(%r15,%rax,8)
vpaddd	%xmm0, %xmm8, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, (%rbx,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm2, %ymm11, %ymm11
vmovupd	%ymm11, (%r15,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm0
addq	$16, %rax
cmpq	$2012, %rax
jne	LBB0_2
