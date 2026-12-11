vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm6
vpaddd	LCPI0_2(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm14
vcvtdq2pd	%xmm0, %ymm8
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm8, -992(%r14,%rax,8)
vmovupd	%ymm6, -960(%r14,%rax,8)
vmovupd	%ymm7, -928(%r14,%rax,8)
vmovupd	%ymm14, -896(%r14,%rax,8)
vpaddd	LCPI0_6(%rip){1to4}, %xmm0, %xmm6
vpaddd	LCPI0_7(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_8(%rip){1to4}, %xmm0, %xmm8
vpaddd	%xmm0, %xmm9, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -864(%r14,%rax,8)
vmovupd	%ymm7, -832(%r14,%rax,8)
vmovupd	%ymm8, -800(%r14,%rax,8)
vmovupd	%ymm14, -768(%r14,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm6
vpaddd	%xmm0, %xmm11, %xmm7
vpaddd	%xmm0, %xmm12, %xmm8
vpaddd	%xmm0, %xmm13, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vmovupd	%ymm6, -736(%r14,%rax,8)
vmovupd	%ymm7, -704(%r14,%rax,8)
vaddpd	%ymm5, %ymm14, %ymm6
vmovupd	%ymm8, -672(%r14,%rax,8)
vmovupd	%ymm6, -640(%r14,%rax,8)
cmpq	$2172, %rax
je	LBB0_3
vpaddd	LCPI0_14(%rip){1to4}, %xmm0, %xmm6
vpaddd	%xmm0, %xmm15, %xmm7
vpaddd	%xmm16, %xmm0, %xmm8
vpaddd	%xmm17, %xmm0, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -608(%r14,%rax,8)
vmovupd	%ymm7, -576(%r14,%rax,8)
vmovupd	%ymm8, -544(%r14,%rax,8)
vmovupd	%ymm14, -512(%r14,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm6
vpaddd	%xmm19, %xmm0, %xmm7
vpaddd	%xmm20, %xmm0, %xmm8
vpaddd	%xmm21, %xmm0, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -480(%r14,%rax,8)
vmovupd	%ymm7, -448(%r14,%rax,8)
vmovupd	%ymm8, -416(%r14,%rax,8)
vmovupd	%ymm14, -384(%r14,%rax,8)
vpaddd	%xmm22, %xmm0, %xmm6
vpaddd	%xmm23, %xmm0, %xmm7
vpaddd	%xmm24, %xmm0, %xmm8
vpaddd	%xmm25, %xmm0, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -352(%r14,%rax,8)
vmovupd	%ymm7, -320(%r14,%rax,8)
vmovupd	%ymm8, -288(%r14,%rax,8)
vmovupd	%ymm14, -256(%r14,%rax,8)
vpaddd	%xmm26, %xmm0, %xmm6
vpaddd	%xmm27, %xmm0, %xmm7
vpaddd	%xmm28, %xmm0, %xmm8
vpaddd	%xmm29, %xmm0, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -224(%r14,%rax,8)
vmovupd	%ymm7, -192(%r14,%rax,8)
vmovupd	%ymm8, -160(%r14,%rax,8)
vmovupd	%ymm14, -128(%r14,%rax,8)
vpaddd	%xmm30, %xmm0, %xmm6
vpaddd	%xmm31, %xmm0, %xmm7
vpaddd	%xmm1, %xmm0, %xmm8
vpaddd	%xmm2, %xmm0, %xmm14
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm14, %ymm14
vaddpd	%ymm5, %ymm6, %ymm6
vaddpd	%ymm5, %ymm7, %ymm7
vaddpd	%ymm5, %ymm8, %ymm8
vaddpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm6, -96(%r14,%rax,8)
vmovupd	%ymm7, -64(%r14,%rax,8)
vmovupd	%ymm8, -32(%r14,%rax,8)
vmovupd	%ymm14, (%r14,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm0
subq	$-128, %rax
jmp	LBB0_1
