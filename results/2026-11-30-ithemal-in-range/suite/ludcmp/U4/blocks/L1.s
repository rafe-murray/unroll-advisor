vpsubd	%xmm0, %xmm7, %xmm1
vpsubd	%xmm0, %xmm11, %xmm2
vpsubd	%xmm0, %xmm12, %xmm3
vpsubd	%xmm0, %xmm13, %xmm4
vcvtdq2pd	%xmm1, %ymm1
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm8, %ymm1, %ymm1
vdivpd	%ymm8, %ymm2, %ymm2
vdivpd	%ymm8, %ymm3, %ymm3
vdivpd	%ymm8, %ymm4, %ymm4
vaddpd	%ymm1, %ymm9, %ymm1
vaddpd	%ymm2, %ymm9, %ymm2
vaddpd	%ymm3, %ymm9, %ymm3
vaddpd	%ymm4, %ymm9, %ymm4
vmovupd	%ymm1, -480(%r13,%rcx,8)
vmovupd	%ymm2, -448(%r13,%rcx,8)
vmovupd	%ymm3, -416(%r13,%rcx,8)
vmovupd	%ymm4, -384(%r13,%rcx,8)
vpsubd	%xmm0, %xmm15, %xmm1
vpsubd	%xmm0, %xmm16, %xmm2
vpsubd	%xmm0, %xmm17, %xmm3
vpsubd	%xmm0, %xmm18, %xmm4
vcvtdq2pd	%xmm1, %ymm1
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm8, %ymm1, %ymm1
vdivpd	%ymm8, %ymm2, %ymm2
vdivpd	%ymm8, %ymm3, %ymm3
vdivpd	%ymm8, %ymm4, %ymm4
vaddpd	%ymm1, %ymm9, %ymm1
vaddpd	%ymm2, %ymm9, %ymm2
vaddpd	%ymm3, %ymm9, %ymm3
vaddpd	%ymm4, %ymm9, %ymm4
vmovupd	%ymm1, -352(%r13,%rcx,8)
vmovupd	%ymm2, -320(%r13,%rcx,8)
vmovupd	%ymm3, -288(%r13,%rcx,8)
vmovupd	%ymm4, -256(%r13,%rcx,8)
vpsubd	%xmm0, %xmm19, %xmm1
vpsubd	%xmm0, %xmm20, %xmm2
vpsubd	%xmm0, %xmm21, %xmm3
vpsubd	%xmm0, %xmm22, %xmm4
vcvtdq2pd	%xmm1, %ymm1
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm8, %ymm1, %ymm1
vdivpd	%ymm8, %ymm2, %ymm2
vdivpd	%ymm8, %ymm3, %ymm3
vdivpd	%ymm8, %ymm4, %ymm4
vaddpd	%ymm1, %ymm9, %ymm1
vaddpd	%ymm2, %ymm9, %ymm2
vaddpd	%ymm3, %ymm9, %ymm3
vmovupd	%ymm1, -224(%r13,%rcx,8)
vmovupd	%ymm2, -192(%r13,%rcx,8)
vaddpd	%ymm4, %ymm9, %ymm1
vmovupd	%ymm3, -160(%r13,%rcx,8)
vmovupd	%ymm1, -128(%r13,%rcx,8)
vpsubd	%xmm0, %xmm23, %xmm1
vpsubd	%xmm0, %xmm24, %xmm2
vpsubd	%xmm0, %xmm25, %xmm3
vcvtdq2pd	%xmm1, %ymm1
vcvtdq2pd	%xmm2, %ymm2
vpsubd	%xmm0, %xmm26, %xmm4
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vdivpd	%ymm8, %ymm1, %ymm1
vdivpd	%ymm8, %ymm2, %ymm2
vdivpd	%ymm8, %ymm3, %ymm3
vdivpd	%ymm8, %ymm4, %ymm4
vaddpd	%ymm1, %ymm9, %ymm1
vaddpd	%ymm2, %ymm9, %ymm2
vaddpd	%ymm3, %ymm9, %ymm3
vmovupd	%ymm1, -96(%r13,%rcx,8)
vmovupd	%ymm2, -64(%r13,%rcx,8)
vmovupd	%ymm3, -32(%r13,%rcx,8)
vaddpd	%ymm4, %ymm9, %ymm1
vmovupd	%ymm1, (%r13,%rcx,8)
addq	$64, %rcx
vpaddd	%xmm27, %xmm0, %xmm0
addq	$-4, %rsi
jne	LBB0_14
