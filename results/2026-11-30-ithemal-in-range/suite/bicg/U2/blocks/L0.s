vpaddd	%xmm1, %xmm0, %xmm10
vpaddd	%xmm2, %xmm0, %xmm11
vcvtdq2pd	%xmm0, %ymm12
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vpaddd	%xmm3, %xmm0, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm10, %ymm10
vdivpd	%ymm4, %ymm11, %ymm11
vmovupd	%ymm12, -224(%r12,%rax,8)
vmovupd	%ymm10, -192(%r12,%rax,8)
vmovupd	%ymm11, -160(%r12,%rax,8)
vdivpd	%ymm4, %ymm13, %ymm10
vmovupd	%ymm10, -128(%r12,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm10
vpaddd	%xmm6, %xmm0, %xmm11
vpaddd	%xmm7, %xmm0, %xmm12
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vpaddd	%xmm0, %xmm8, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm4, %ymm10, %ymm10
vdivpd	%ymm4, %ymm11, %ymm11
vdivpd	%ymm4, %ymm12, %ymm12
vmovupd	%ymm10, -96(%r12,%rax,8)
vmovupd	%ymm11, -64(%r12,%rax,8)
vmovupd	%ymm12, -32(%r12,%rax,8)
vdivpd	%ymm4, %ymm13, %ymm10
vmovupd	%ymm10, (%r12,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm0
addq	$32, %rax
cmpq	$1916, %rax
jne	LBB0_1
