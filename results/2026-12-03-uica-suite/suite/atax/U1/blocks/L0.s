vpaddd	%xmm1, %xmm0, %xmm7
vpaddd	%xmm2, %xmm0, %xmm8
vcvtdq2pd	%xmm0, %ymm9
vcvtdq2pd	%xmm7, %ymm7
vpaddd	%xmm3, %xmm0, %xmm10
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm4, %ymm9, %ymm9
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm10, %ymm10
vaddpd	%ymm5, %ymm9, %ymm9
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vmovupd	%ymm9, -96(%r14,%rax,8)
vmovupd	%ymm7, -64(%r14,%rax,8)
vmovupd	%ymm8, -32(%r14,%rax,8)
vaddpd	%ymm5, %ymm10, %ymm7
vmovupd	%ymm7, (%r14,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm0
addq	$16, %rax
cmpq	$2108, %rax
jne	LBB0_1
