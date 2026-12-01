vpaddd	%xmm1, %xmm0, %xmm6
vpaddd	%xmm2, %xmm0, %xmm7
vcvtdq2pd	%xmm0, %ymm8
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vpaddd	%xmm3, %xmm0, %xmm9
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm8, -96(%r12,%rax,8)
vmovupd	%ymm6, -64(%r12,%rax,8)
vmovupd	%ymm7, -32(%r12,%rax,8)
vdivpd	%ymm4, %ymm9, %ymm6
vmovupd	%ymm6, (%r12,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm0
addq	$16, %rax
cmpq	$1900, %rax
jne	LBB0_1
