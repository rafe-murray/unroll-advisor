vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_2(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm0, %ymm8
vcvtdq2pd	%xmm7, %ymm7
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm24, %ymm24
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm24, %ymm24
vmovupd	%ymm8, -2016(%r12,%rax,8)
vmovupd	%ymm7, -1984(%r12,%rax,8)
vdivpd	%ymm4, %ymm9, %ymm7
vmovupd	%ymm24, -1952(%r12,%rax,8)
vmovupd	%ymm7, -1920(%r12,%rax,8)
vpaddd	LCPI0_5(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_6(%rip){1to4}, %xmm0, %xmm8
vpaddd	LCPI0_7(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vpaddd	LCPI0_8(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm7, -1888(%r12,%rax,8)
vmovupd	%ymm8, -1856(%r12,%rax,8)
vdivpd	%ymm4, %ymm24, %ymm7
vmovupd	%ymm9, -1824(%r12,%rax,8)
vmovupd	%ymm7, -1792(%r12,%rax,8)
vpaddd	LCPI0_9(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_10(%rip){1to4}, %xmm0, %xmm8
vpaddd	LCPI0_11(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vpaddd	LCPI0_12(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm7, -1760(%r12,%rax,8)
vmovupd	%ymm8, -1728(%r12,%rax,8)
vdivpd	%ymm4, %ymm24, %ymm7
vmovupd	%ymm9, -1696(%r12,%rax,8)
vmovupd	%ymm7, -1664(%r12,%rax,8)
vpaddd	LCPI0_13(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_14(%rip){1to4}, %xmm0, %xmm8
vpaddd	LCPI0_15(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vpaddd	LCPI0_16(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm7, -1632(%r12,%rax,8)
vmovupd	%ymm8, -1600(%r12,%rax,8)
vdivpd	%ymm4, %ymm24, %ymm7
vmovupd	%ymm9, -1568(%r12,%rax,8)
vmovupd	%ymm7, -1536(%r12,%rax,8)
vpaddd	LCPI0_17(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_18(%rip){1to4}, %xmm0, %xmm8
vpaddd	LCPI0_19(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vpaddd	LCPI0_20(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm7, -1504(%r12,%rax,8)
vmovupd	%ymm8, -1472(%r12,%rax,8)
vdivpd	%ymm4, %ymm24, %ymm7
vmovupd	%ymm9, -1440(%r12,%rax,8)
vmovupd	%ymm7, -1408(%r12,%rax,8)
vpaddd	LCPI0_21(%rip){1to4}, %xmm0, %xmm7
vpaddd	LCPI0_22(%rip){1to4}, %xmm0, %xmm8
vpaddd	LCPI0_23(%rip){1to4}, %xmm0, %xmm9
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm8, %ymm8
vpaddd	LCPI0_24(%rip){1to4}, %xmm0, %xmm24
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm7, -1376(%r12,%rax,8)
vmovupd	%ymm8, -1344(%r12,%rax,8)
vdivpd	%ymm4, %ymm24, %ymm7
vmovupd	%ymm9, -1312(%r12,%rax,8)
vmovupd	%ymm7, -1280(%r12,%rax,8)
cmpq	$2044, %rax
je	LBB0_3
vpaddd	LCPI0_25(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1248(%r12,%rax,8)
vpaddd	LCPI0_26(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1216(%r12,%rax,8)
vpaddd	LCPI0_27(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1184(%r12,%rax,8)
vpaddd	LCPI0_28(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1152(%r12,%rax,8)
vpaddd	LCPI0_29(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1120(%r12,%rax,8)
vpaddd	LCPI0_30(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1088(%r12,%rax,8)
vpaddd	LCPI0_31(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1056(%r12,%rax,8)
vpaddd	LCPI0_32(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -1024(%r12,%rax,8)
vpaddd	LCPI0_33(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -992(%r12,%rax,8)
vpaddd	LCPI0_34(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -960(%r12,%rax,8)
vpaddd	LCPI0_35(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -928(%r12,%rax,8)
vpaddd	LCPI0_36(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -896(%r12,%rax,8)
vpaddd	LCPI0_37(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -864(%r12,%rax,8)
vpaddd	LCPI0_38(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -832(%r12,%rax,8)
vpaddd	LCPI0_39(%rip){1to4}, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -800(%r12,%rax,8)
vpaddd	%xmm0, %xmm10, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -768(%r12,%rax,8)
vpaddd	%xmm0, %xmm11, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -736(%r12,%rax,8)
vpaddd	%xmm25, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -704(%r12,%rax,8)
vpaddd	%xmm0, %xmm12, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -672(%r12,%rax,8)
vpaddd	%xmm26, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -640(%r12,%rax,8)
vpaddd	%xmm0, %xmm13, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -608(%r12,%rax,8)
vpaddd	%xmm27, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -576(%r12,%rax,8)
vpaddd	%xmm0, %xmm14, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -544(%r12,%rax,8)
vpaddd	%xmm28, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -512(%r12,%rax,8)
vpaddd	%xmm0, %xmm15, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -480(%r12,%rax,8)
vpaddd	%xmm29, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -448(%r12,%rax,8)
vpaddd	%xmm16, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -416(%r12,%rax,8)
vpaddd	%xmm30, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -384(%r12,%rax,8)
vpaddd	%xmm17, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -352(%r12,%rax,8)
vpaddd	%xmm31, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -320(%r12,%rax,8)
vpaddd	%xmm18, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -288(%r12,%rax,8)
vpaddd	%xmm1, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -256(%r12,%rax,8)
vpaddd	%xmm19, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -224(%r12,%rax,8)
vpaddd	%xmm2, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -192(%r12,%rax,8)
vpaddd	%xmm20, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -160(%r12,%rax,8)
vpaddd	%xmm3, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -128(%r12,%rax,8)
vpaddd	%xmm21, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -96(%r12,%rax,8)
vpaddd	%xmm5, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -64(%r12,%rax,8)
vpaddd	%xmm22, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, -32(%r12,%rax,8)
vpaddd	%xmm6, %xmm0, %xmm7
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm7, (%r12,%rax,8)
vpaddd	%xmm23, %xmm0, %xmm0
addq	$256, %rax
jmp	LBB0_1
