vpaddd	%xmm1, %xmm0, %xmm19
vpaddd	%xmm2, %xmm0, %xmm20
vpaddd	%xmm3, %xmm0, %xmm21
vcvtdq2pd	%xmm0, %ymm22
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vaddpd	%ymm5, %ymm22, %ymm22
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm20, %ymm20
vaddpd	%ymm5, %ymm21, %ymm21
vmovupd	%ymm22, -480(%r14,%rax,8)
vmovupd	%ymm19, -448(%r14,%rax,8)
vmovupd	%ymm20, -416(%r14,%rax,8)
vmovupd	%ymm21, -384(%r14,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm19
vpaddd	%xmm7, %xmm0, %xmm20
vpaddd	%xmm8, %xmm0, %xmm21
vpaddd	%xmm9, %xmm0, %xmm22
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm20, %ymm20
vaddpd	%ymm5, %ymm21, %ymm21
vaddpd	%ymm5, %ymm22, %ymm22
vmovupd	%ymm19, -352(%r14,%rax,8)
vmovupd	%ymm20, -320(%r14,%rax,8)
vmovupd	%ymm21, -288(%r14,%rax,8)
vmovupd	%ymm22, -256(%r14,%rax,8)
vpaddd	%xmm10, %xmm0, %xmm19
vpaddd	%xmm11, %xmm0, %xmm20
vpaddd	%xmm12, %xmm0, %xmm21
vpaddd	%xmm13, %xmm0, %xmm22
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm20, %ymm20
vaddpd	%ymm5, %ymm21, %ymm21
vmovupd	%ymm19, -224(%r14,%rax,8)
vmovupd	%ymm20, -192(%r14,%rax,8)
vaddpd	%ymm5, %ymm22, %ymm19
vmovupd	%ymm21, -160(%r14,%rax,8)
vmovupd	%ymm19, -128(%r14,%rax,8)
cmpq	$2108, %rax
je	LBB0_3
vpaddd	%xmm14, %xmm0, %xmm19
vpaddd	%xmm15, %xmm0, %xmm20
vpaddd	%xmm16, %xmm0, %xmm21
vpaddd	%xmm17, %xmm0, %xmm22
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm20, %ymm20
vaddpd	%ymm5, %ymm21, %ymm21
vaddpd	%ymm5, %ymm22, %ymm22
vmovupd	%ymm19, -96(%r14,%rax,8)
vmovupd	%ymm20, -64(%r14,%rax,8)
vmovupd	%ymm21, -32(%r14,%rax,8)
vmovupd	%ymm22, (%r14,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm0
addq	$64, %rax
jmp	LBB0_1
