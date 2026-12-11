vpsubd	%xmm0, %xmm7, %xmm1
vpsubd	%xmm0, %xmm11, %xmm2
vpsubd	%xmm0, %xmm12, %xmm3
vcvtdq2pd	%xmm1, %ymm1
vcvtdq2pd	%xmm2, %ymm2
vpsubd	%xmm0, %xmm13, %xmm4
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm8, %ymm1, %ymm1
vdivpd	%ymm8, %ymm2, %ymm2
vdivpd	%ymm8, %ymm3, %ymm3
vdivpd	%ymm8, %ymm4, %ymm4
vaddpd	%ymm1, %ymm9, %ymm1
vaddpd	%ymm2, %ymm9, %ymm2
vaddpd	%ymm3, %ymm9, %ymm3
vmovupd	%ymm1, -96(%r13,%rdx,8)
vmovupd	%ymm2, -64(%r13,%rdx,8)
vmovupd	%ymm3, -32(%r13,%rdx,8)
vaddpd	%ymm4, %ymm9, %ymm1
vmovupd	%ymm1, (%r13,%rdx,8)
addq	$16, %rdx
vpaddd	%xmm0, %xmm14, %xmm0
cmpq	%rdx, %rcx
jne	LBB0_11
