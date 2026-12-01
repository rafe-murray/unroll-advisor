vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm19
vpaddd	LCPI0_2(%rip){1to4}, %xmm0, %xmm2
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm20
vcvtdq2pd	%xmm0, %ymm3
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm20, %ymm20
vaddpd	%ymm5, %ymm3, %ymm3
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm2, %ymm2
vaddpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm3, -2016(%r14,%rax,8)
vmovupd	%ymm19, -1984(%r14,%rax,8)
vmovupd	%ymm2, -1952(%r14,%rax,8)
vmovupd	%ymm20, -1920(%r14,%rax,8)
vpaddd	LCPI0_6(%rip){1to4}, %xmm0, %xmm2
vpaddd	LCPI0_7(%rip){1to4}, %xmm0, %xmm3
vpaddd	LCPI0_8(%rip){1to4}, %xmm0, %xmm19
vpaddd	LCPI0_9(%rip){1to4}, %xmm0, %xmm20
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vaddpd	%ymm5, %ymm2, %ymm2
vaddpd	%ymm5, %ymm3, %ymm3
vaddpd	%ymm5, %ymm19, %ymm19
vaddpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm2, -1888(%r14,%rax,8)
vmovupd	%ymm3, -1856(%r14,%rax,8)
vmovupd	%ymm19, -1824(%r14,%rax,8)
vmovupd	%ymm20, -1792(%r14,%rax,8)
vpaddd	LCPI0_10(%rip){1to4}, %xmm0, %xmm2
vpaddd	LCPI0_11(%rip){1to4}, %xmm0, %xmm3
vpaddd	LCPI0_12(%rip){1to4}, %xmm0, %xmm19
vpaddd	LCPI0_13(%rip){1to4}, %xmm0, %xmm20
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm19, %ymm19
vdivpd	%ymm4, %ymm20, %ymm20
vaddpd	%ymm5, %ymm2, %ymm2
vaddpd	%ymm5, %ymm3, %ymm3
vaddpd	%ymm5, %ymm19, %ymm19
vmovupd	%ymm2, -1760(%r14,%rax,8)
vmovupd	%ymm3, -1728(%r14,%rax,8)
vaddpd	%ymm5, %ymm20, %ymm2
vmovupd	%ymm19, -1696(%r14,%rax,8)
vmovupd	%ymm2, -1664(%r14,%rax,8)
cmpq	$2300, %rax
je	LBB0_3
vpaddd	LCPI0_14(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1632(%r14,%rax,8)
vpaddd	LCPI0_15(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1600(%r14,%rax,8)
vpaddd	LCPI0_16(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1568(%r14,%rax,8)
vpaddd	LCPI0_17(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1536(%r14,%rax,8)
vpaddd	LCPI0_18(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1504(%r14,%rax,8)
vpaddd	LCPI0_19(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1472(%r14,%rax,8)
vpaddd	LCPI0_20(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1440(%r14,%rax,8)
vpaddd	LCPI0_21(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1408(%r14,%rax,8)
vpaddd	LCPI0_22(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1376(%r14,%rax,8)
vpaddd	LCPI0_23(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1344(%r14,%rax,8)
vpaddd	LCPI0_24(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1312(%r14,%rax,8)
vpaddd	LCPI0_25(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1280(%r14,%rax,8)
vpaddd	LCPI0_26(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1248(%r14,%rax,8)
vpaddd	LCPI0_27(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1216(%r14,%rax,8)
vpaddd	LCPI0_28(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1184(%r14,%rax,8)
vpaddd	LCPI0_29(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1152(%r14,%rax,8)
vpaddd	LCPI0_30(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1120(%r14,%rax,8)
vpaddd	LCPI0_31(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1088(%r14,%rax,8)
vpaddd	LCPI0_32(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1056(%r14,%rax,8)
vpaddd	LCPI0_33(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -1024(%r14,%rax,8)
vpaddd	LCPI0_34(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -992(%r14,%rax,8)
vpaddd	LCPI0_35(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -960(%r14,%rax,8)
vpaddd	LCPI0_36(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -928(%r14,%rax,8)
vpaddd	LCPI0_37(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -896(%r14,%rax,8)
vpaddd	LCPI0_38(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -864(%r14,%rax,8)
vpaddd	LCPI0_39(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -832(%r14,%rax,8)
vpaddd	LCPI0_40(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -800(%r14,%rax,8)
vpaddd	LCPI0_41(%rip){1to4}, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -768(%r14,%rax,8)
vpaddd	%xmm21, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -736(%r14,%rax,8)
vpaddd	%xmm22, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -704(%r14,%rax,8)
vpaddd	%xmm23, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -672(%r14,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -640(%r14,%rax,8)
vpaddd	%xmm24, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -608(%r14,%rax,8)
vpaddd	%xmm7, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -576(%r14,%rax,8)
vpaddd	%xmm25, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -544(%r14,%rax,8)
vpaddd	%xmm0, %xmm8, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -512(%r14,%rax,8)
vpaddd	%xmm26, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -480(%r14,%rax,8)
vpaddd	%xmm0, %xmm9, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -448(%r14,%rax,8)
vpaddd	%xmm27, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -416(%r14,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -384(%r14,%rax,8)
vpaddd	%xmm28, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -352(%r14,%rax,8)
vpaddd	%xmm0, %xmm11, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -320(%r14,%rax,8)
vpaddd	%xmm29, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -288(%r14,%rax,8)
vpaddd	%xmm0, %xmm12, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -256(%r14,%rax,8)
vpaddd	%xmm30, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -224(%r14,%rax,8)
vpaddd	%xmm0, %xmm13, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -192(%r14,%rax,8)
vpaddd	%xmm31, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -160(%r14,%rax,8)
vpaddd	%xmm0, %xmm14, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -128(%r14,%rax,8)
vpaddd	%xmm0, %xmm15, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -96(%r14,%rax,8)
vpaddd	%xmm16, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -64(%r14,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -32(%r14,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vaddpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, (%r14,%rax,8)
vpaddd	%xmm1, %xmm0, %xmm0
addq	$256, %rax
jmp	LBB0_1
