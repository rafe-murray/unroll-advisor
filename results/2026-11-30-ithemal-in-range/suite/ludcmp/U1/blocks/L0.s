vmovupd	%ymm1, -96(%r15,%rax,8)
vmovupd	%ymm1, -64(%r15,%rax,8)
vmovupd	%ymm1, -32(%r15,%rax,8)
vmovupd	%ymm1, (%r15,%rax,8)
vmovupd	%ymm1, -96(%r12,%rax,8)
vmovupd	%ymm1, -64(%r12,%rax,8)
vmovupd	%ymm1, -32(%r12,%rax,8)
vmovupd	%ymm1, (%r12,%rax,8)
vpmovqd	%ymm0, %xmm10
vpsubd	%xmm2, %xmm10, %xmm11
vpaddd	%xmm3, %xmm10, %xmm12
vpaddd	%xmm4, %xmm10, %xmm13
vpaddd	%xmm5, %xmm10, %xmm10
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm11, %ymm11
vdivpd	%ymm6, %ymm12, %ymm12
vdivpd	%ymm6, %ymm13, %ymm13
vdivpd	%ymm6, %ymm10, %ymm10
vmulpd	%ymm7, %ymm11, %ymm11
vmulpd	%ymm7, %ymm12, %ymm12
vmulpd	%ymm7, %ymm13, %ymm13
vmulpd	%ymm7, %ymm10, %ymm10
vaddpd	%ymm8, %ymm11, %ymm11
vaddpd	%ymm8, %ymm12, %ymm12
vaddpd	%ymm8, %ymm13, %ymm13
vmovupd	%ymm11, -96(%r14,%rax,8)
vmovupd	%ymm12, -64(%r14,%rax,8)
vmovupd	%ymm13, -32(%r14,%rax,8)
vaddpd	%ymm8, %ymm10, %ymm10
vmovupd	%ymm10, (%r14,%rax,8)
vpaddq	%ymm0, %ymm9, %ymm0
addq	$16, %rax
cmpq	$2012, %rax
jne	LBB0_2
