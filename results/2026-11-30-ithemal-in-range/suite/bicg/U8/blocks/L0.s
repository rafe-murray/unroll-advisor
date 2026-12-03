vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm3
vpaddd	LCPI0_2(%rip){1to4}, %xmm0, %xmm5
vcvtdq2pd	%xmm0, %ymm6
vcvtdq2pd	%xmm3, %ymm3
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm6, -992(%r12,%rax,8)
vmovupd	%ymm3, -960(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm5, -928(%r12,%rax,8)
vmovupd	%ymm3, -896(%r12,%rax,8)
vpaddd	LCPI0_5(%rip){1to4}, %xmm0, %xmm3
vpaddd	LCPI0_6(%rip){1to4}, %xmm0, %xmm5
vpaddd	LCPI0_7(%rip){1to4}, %xmm0, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vpaddd	%xmm0, %xmm8, %xmm7
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm3, -864(%r12,%rax,8)
vmovupd	%ymm5, -832(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm6, -800(%r12,%rax,8)
vmovupd	%ymm3, -768(%r12,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm3
vpaddd	%xmm0, %xmm10, %xmm5
vpaddd	%xmm0, %xmm11, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vpaddd	%xmm0, %xmm12, %xmm7
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm3, -736(%r12,%rax,8)
vmovupd	%ymm5, -704(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm6, -672(%r12,%rax,8)
vmovupd	%ymm3, -640(%r12,%rax,8)
vpaddd	%xmm0, %xmm13, %xmm3
vpaddd	%xmm0, %xmm14, %xmm5
vpaddd	%xmm0, %xmm15, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vpaddd	%xmm16, %xmm0, %xmm7
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm3, -608(%r12,%rax,8)
vmovupd	%ymm5, -576(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm6, -544(%r12,%rax,8)
vmovupd	%ymm3, -512(%r12,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm3
vpaddd	%xmm18, %xmm0, %xmm5
vpaddd	%xmm19, %xmm0, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vpaddd	%xmm20, %xmm0, %xmm7
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm3, -480(%r12,%rax,8)
vmovupd	%ymm5, -448(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm6, -416(%r12,%rax,8)
vmovupd	%ymm3, -384(%r12,%rax,8)
vpaddd	%xmm21, %xmm0, %xmm3
vpaddd	%xmm22, %xmm0, %xmm5
vpaddd	%xmm23, %xmm0, %xmm6
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vpaddd	%xmm24, %xmm0, %xmm7
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm3, -352(%r12,%rax,8)
vmovupd	%ymm5, -320(%r12,%rax,8)
vdivpd	%ymm4, %ymm7, %ymm3
vmovupd	%ymm6, -288(%r12,%rax,8)
vmovupd	%ymm3, -256(%r12,%rax,8)
cmpq	$1916, %rax
je	LBB0_3
vpaddd	%xmm25, %xmm0, %xmm3
vpaddd	%xmm26, %xmm0, %xmm5
vpaddd	%xmm27, %xmm0, %xmm6
vpaddd	%xmm28, %xmm0, %xmm7
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm3, -224(%r12,%rax,8)
vmovupd	%ymm5, -192(%r12,%rax,8)
vmovupd	%ymm6, -160(%r12,%rax,8)
vmovupd	%ymm7, -128(%r12,%rax,8)
vpaddd	%xmm29, %xmm0, %xmm3
vpaddd	%xmm30, %xmm0, %xmm5
vpaddd	%xmm31, %xmm0, %xmm6
vpaddd	%xmm1, %xmm0, %xmm7
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm3, -96(%r12,%rax,8)
vmovupd	%ymm5, -64(%r12,%rax,8)
vmovupd	%ymm6, -32(%r12,%rax,8)
vmovupd	%ymm7, (%r12,%rax,8)
vpaddd	%xmm2, %xmm0, %xmm0
subq	$-128, %rax
jmp	LBB0_1
