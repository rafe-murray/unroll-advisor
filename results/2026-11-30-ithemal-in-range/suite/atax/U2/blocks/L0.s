vpaddd	%xmm1, %xmm0, %xmm11
vpaddd	%xmm2, %xmm0, %xmm12
vpaddd	%xmm3, %xmm0, %xmm13
vcvtdq2pd	%xmm0, %ymm14
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vdivpd	%ymm4, %ymm11, %ymm11
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm13, %ymm13
vaddpd	%ymm5, %ymm14, %ymm14
vaddpd	%ymm5, %ymm11, %ymm11
vaddpd	%ymm5, %ymm12, %ymm12
vmovupd	%ymm14, -224(%r14,%rax,8)
vmovupd	%ymm11, -192(%r14,%rax,8)
vaddpd	%ymm5, %ymm13, %ymm11
vmovupd	%ymm12, -160(%r14,%rax,8)
vmovupd	%ymm11, -128(%r14,%rax,8)
cmpq	$2108, %rax
je	LBB0_3
vpaddd	%xmm6, %xmm0, %xmm11
vpaddd	%xmm7, %xmm0, %xmm12
vpaddd	%xmm0, %xmm8, %xmm13
vpaddd	%xmm0, %xmm9, %xmm14
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm11, %ymm11
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm11, %ymm11
vaddpd	%ymm5, %ymm12, %ymm12
vaddpd	%ymm5, %ymm13, %ymm13
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm11, -96(%r14,%rax,8)
vmovupd	%ymm12, -64(%r14,%rax,8)
vmovupd	%ymm13, -32(%r14,%rax,8)
vmovupd	%ymm14, (%r14,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm0
addq	$32, %rax
jmp	LBB0_1
