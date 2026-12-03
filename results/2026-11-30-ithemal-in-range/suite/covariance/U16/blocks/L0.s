vpaddq	LCPI0_1(%rip){1to4}, %ymm1, %ymm17
vpaddq	LCPI0_2(%rip){1to4}, %ymm1, %ymm2
vpmullq	%ymm16, %ymm1, %ymm18
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpaddq	LCPI0_3(%rip){1to4}, %ymm1, %ymm3
vpmullq	%ymm16, %ymm3, %ymm3
vcvtuqq2pd	%ymm18, %ymm18
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vmovupd	%ymm18, -2016(%rax,%rdx,8)
vmovupd	%ymm17, -1984(%rax,%rdx,8)
vmovupd	%ymm2, -1952(%rax,%rdx,8)
vmovupd	%ymm3, -1920(%rax,%rdx,8)
vpaddq	LCPI0_5(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_6(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_7(%rip){1to4}, %ymm1, %ymm17
vpaddq	LCPI0_8(%rip){1to4}, %ymm1, %ymm18
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1888(%rax,%rdx,8)
vmovupd	%ymm3, -1856(%rax,%rdx,8)
vmovupd	%ymm17, -1824(%rax,%rdx,8)
vpaddq	LCPI0_9(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_10(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_11(%rip){1to4}, %ymm1, %ymm17
vpaddq	LCPI0_12(%rip){1to4}, %ymm1, %ymm19
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm19, %ymm19
vmovupd	%ymm18, -1792(%rax,%rdx,8)
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm19, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1760(%rax,%rdx,8)
vmovupd	%ymm3, -1728(%rax,%rdx,8)
vmovupd	%ymm17, -1696(%rax,%rdx,8)
vmovupd	%ymm18, -1664(%rax,%rdx,8)
vpaddq	LCPI0_13(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_14(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_15(%rip){1to4}, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpaddq	LCPI0_16(%rip){1to4}, %ymm1, %ymm18
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1632(%rax,%rdx,8)
vmovupd	%ymm3, -1600(%rax,%rdx,8)
vmovupd	%ymm17, -1568(%rax,%rdx,8)
vmovupd	%ymm18, -1536(%rax,%rdx,8)
vpaddq	LCPI0_17(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_18(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_19(%rip){1to4}, %ymm1, %ymm17
vpaddq	LCPI0_20(%rip){1to4}, %ymm1, %ymm18
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1504(%rax,%rdx,8)
vmovupd	%ymm3, -1472(%rax,%rdx,8)
vmovupd	%ymm17, -1440(%rax,%rdx,8)
vpaddq	LCPI0_21(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_22(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_23(%rip){1to4}, %ymm1, %ymm17
vpaddq	LCPI0_24(%rip){1to4}, %ymm1, %ymm19
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm19, %ymm19
vmovupd	%ymm18, -1408(%rax,%rdx,8)
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm19, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1376(%rax,%rdx,8)
vmovupd	%ymm3, -1344(%rax,%rdx,8)
vmovupd	%ymm17, -1312(%rax,%rdx,8)
vmovupd	%ymm18, -1280(%rax,%rdx,8)
vpaddq	LCPI0_25(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_26(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_27(%rip){1to4}, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpaddq	LCPI0_28(%rip){1to4}, %ymm1, %ymm18
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -1248(%rax,%rdx,8)
vmovupd	%ymm3, -1216(%rax,%rdx,8)
vmovupd	%ymm17, -1184(%rax,%rdx,8)
vpaddq	LCPI0_29(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_30(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_31(%rip){1to4}, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vmovupd	%ymm18, -1152(%rax,%rdx,8)
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -1120(%rax,%rdx,8)
vpaddq	LCPI0_32(%rip){1to4}, %ymm1, %ymm2
vpmullq	%ymm16, %ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm3, -1088(%rax,%rdx,8)
vmovupd	%ymm17, -1056(%rax,%rdx,8)
vmovupd	%ymm2, -1024(%rax,%rdx,8)
vpaddq	LCPI0_33(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_34(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_35(%rip){1to4}, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -992(%rax,%rdx,8)
vpaddq	%ymm5, %ymm1, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm3, -960(%rax,%rdx,8)
vmovupd	%ymm17, -928(%rax,%rdx,8)
vpaddq	%ymm6, %ymm1, %ymm3
vpaddq	%ymm7, %ymm1, %ymm17
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vmovupd	%ymm2, -896(%rax,%rdx,8)
vcvtuqq2pd	%ymm3, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -864(%rax,%rdx,8)
vpaddq	%ymm1, %ymm8, %ymm2
vcvtuqq2pd	%ymm17, %ymm3
vdivpd	%ymm4, %ymm3, %ymm3
vmovupd	%ymm3, -832(%rax,%rdx,8)
vpaddq	%ymm1, %ymm9, %ymm3
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vmovupd	%ymm2, -800(%rax,%rdx,8)
vmovupd	%ymm3, -768(%rax,%rdx,8)
vpaddq	%ymm1, %ymm10, %ymm2
vpmullq	%ymm16, %ymm2, %ymm2
vpaddq	%ymm1, %ymm11, %ymm3
vpmullq	%ymm16, %ymm3, %ymm3
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -736(%rax,%rdx,8)
vcvtuqq2pd	%ymm3, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -704(%rax,%rdx,8)
vpaddq	%ymm1, %ymm12, %ymm2
vpmullq	%ymm16, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -672(%rax,%rdx,8)
vpaddq	%ymm1, %ymm13, %ymm2
vpmullq	%ymm16, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm4, %ymm2, %ymm2
vmovupd	%ymm2, -640(%rax,%rdx,8)
cmpq	$1024, %rdx
je	LBB0_4
vpaddq	LCPI0_45(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_46(%rip){1to4}, %ymm1, %ymm3
vpaddq	LCPI0_47(%rip){1to4}, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpaddq	LCPI0_48(%rip){1to4}, %ymm1, %ymm18
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -608(%rax,%rdx,8)
vmovupd	%ymm3, -576(%rax,%rdx,8)
vmovupd	%ymm17, -544(%rax,%rdx,8)
vmovupd	%ymm18, -512(%rax,%rdx,8)
vpaddq	LCPI0_49(%rip){1to4}, %ymm1, %ymm2
vpaddq	LCPI0_50(%rip){1to4}, %ymm1, %ymm3
vpaddq	%ymm20, %ymm1, %ymm17
vpaddq	%ymm21, %ymm1, %ymm18
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -480(%rax,%rdx,8)
vmovupd	%ymm3, -448(%rax,%rdx,8)
vmovupd	%ymm17, -416(%rax,%rdx,8)
vpaddq	%ymm22, %ymm1, %ymm2
vpaddq	%ymm23, %ymm1, %ymm3
vpaddq	%ymm24, %ymm1, %ymm17
vpaddq	%ymm25, %ymm1, %ymm19
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm19, %ymm19
vmovupd	%ymm18, -384(%rax,%rdx,8)
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm19, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -352(%rax,%rdx,8)
vmovupd	%ymm3, -320(%rax,%rdx,8)
vmovupd	%ymm17, -288(%rax,%rdx,8)
vmovupd	%ymm18, -256(%rax,%rdx,8)
vpaddq	%ymm26, %ymm1, %ymm2
vpaddq	%ymm27, %ymm1, %ymm3
vpaddq	%ymm28, %ymm1, %ymm17
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpaddq	%ymm29, %ymm1, %ymm18
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -224(%rax,%rdx,8)
vmovupd	%ymm3, -192(%rax,%rdx,8)
vmovupd	%ymm17, -160(%rax,%rdx,8)
vmovupd	%ymm18, -128(%rax,%rdx,8)
vpaddq	%ymm30, %ymm1, %ymm2
vpaddq	%ymm1, %ymm14, %ymm3
vpaddq	%ymm31, %ymm1, %ymm17
vpaddq	%ymm15, %ymm1, %ymm18
vpmullq	%ymm16, %ymm2, %ymm2
vpmullq	%ymm16, %ymm3, %ymm3
vpmullq	%ymm16, %ymm17, %ymm17
vpmullq	%ymm16, %ymm18, %ymm18
vcvtuqq2pd	%ymm2, %ymm2
vcvtuqq2pd	%ymm3, %ymm3
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm18, %ymm18
vdivpd	%ymm4, %ymm2, %ymm2
vdivpd	%ymm4, %ymm3, %ymm3
vdivpd	%ymm4, %ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm2, -96(%rax,%rdx,8)
vmovupd	%ymm3, -64(%rax,%rdx,8)
vmovupd	%ymm17, -32(%rax,%rdx,8)
vmovupd	%ymm18, (%rax,%rdx,8)
addq	$256, %rdx
vpaddq	%ymm0, %ymm1, %ymm1
jmp	LBB0_2
