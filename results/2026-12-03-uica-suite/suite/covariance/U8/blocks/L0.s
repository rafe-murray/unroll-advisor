vpaddq	LCPI0_1(%rip){1to4}, %ymm3, %ymm5
vpaddq	LCPI0_2(%rip){1to4}, %ymm3, %ymm13
vpaddq	LCPI0_3(%rip){1to4}, %ymm3, %ymm6
vpmullq	%ymm2, %ymm3, %ymm14
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm13, %ymm13
vpmullq	%ymm2, %ymm6, %ymm6
vcvtuqq2pd	%ymm14, %ymm14
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm6, %ymm6
vdivpd	%ymm4, %ymm14, %ymm14
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm6, %ymm6
vmovupd	%ymm14, -992(%rax,%rdx,8)
vmovupd	%ymm5, -960(%rax,%rdx,8)
vmovupd	%ymm13, -928(%rax,%rdx,8)
vmovupd	%ymm6, -896(%rax,%rdx,8)
vpaddq	LCPI0_5(%rip){1to4}, %ymm3, %ymm5
vpaddq	LCPI0_6(%rip){1to4}, %ymm3, %ymm6
vpaddq	LCPI0_7(%rip){1to4}, %ymm3, %ymm13
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm13, %ymm13
vpaddq	%ymm3, %ymm8, %ymm14
vpmullq	%ymm2, %ymm14, %ymm14
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vmovupd	%ymm5, -864(%rax,%rdx,8)
vmovupd	%ymm6, -832(%rax,%rdx,8)
vmovupd	%ymm13, -800(%rax,%rdx,8)
vmovupd	%ymm14, -768(%rax,%rdx,8)
vpaddq	%ymm3, %ymm9, %ymm5
vpaddq	%ymm3, %ymm10, %ymm6
vpaddq	%ymm3, %ymm11, %ymm13
vpaddq	%ymm3, %ymm12, %ymm14
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm13, %ymm13
vpmullq	%ymm2, %ymm14, %ymm14
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm13, %ymm13
vmovupd	%ymm5, -736(%rax,%rdx,8)
vmovupd	%ymm6, -704(%rax,%rdx,8)
vdivpd	%ymm4, %ymm14, %ymm5
vmovupd	%ymm13, -672(%rax,%rdx,8)
vmovupd	%ymm5, -640(%rax,%rdx,8)
cmpq	$1152, %rdx
je	LBB0_4
vpaddq	LCPI0_13(%rip){1to4}, %ymm3, %ymm5
vpaddq	LCPI0_14(%rip){1to4}, %ymm3, %ymm6
vpaddq	%ymm3, %ymm15, %ymm13
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm13, %ymm13
vpaddq	%ymm16, %ymm3, %ymm14
vpmullq	%ymm2, %ymm14, %ymm14
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vmovupd	%ymm5, -608(%rax,%rdx,8)
vmovupd	%ymm6, -576(%rax,%rdx,8)
vmovupd	%ymm13, -544(%rax,%rdx,8)
vmovupd	%ymm14, -512(%rax,%rdx,8)
vpaddq	%ymm17, %ymm3, %ymm5
vpaddq	%ymm18, %ymm3, %ymm6
vpaddq	%ymm19, %ymm3, %ymm13
vpaddq	%ymm20, %ymm3, %ymm14
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm13, %ymm13
vpmullq	%ymm2, %ymm14, %ymm14
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vmovupd	%ymm5, -480(%rax,%rdx,8)
vmovupd	%ymm6, -448(%rax,%rdx,8)
vmovupd	%ymm13, -416(%rax,%rdx,8)
vpaddq	%ymm21, %ymm3, %ymm5
vpaddq	%ymm22, %ymm3, %ymm6
vpaddq	%ymm23, %ymm3, %ymm13
vpaddq	%ymm24, %ymm3, %ymm7
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm13, %ymm13
vpmullq	%ymm2, %ymm7, %ymm7
vmovupd	%ymm14, -384(%rax,%rdx,8)
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm7, %ymm7
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm7, %ymm7
vmovupd	%ymm5, -352(%rax,%rdx,8)
vmovupd	%ymm6, -320(%rax,%rdx,8)
vmovupd	%ymm13, -288(%rax,%rdx,8)
vmovupd	%ymm7, -256(%rax,%rdx,8)
vpaddq	%ymm25, %ymm3, %ymm5
vpaddq	%ymm26, %ymm3, %ymm6
vpaddq	%ymm27, %ymm3, %ymm7
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm7, %ymm7
vpaddq	%ymm28, %ymm3, %ymm13
vpmullq	%ymm2, %ymm13, %ymm13
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm13, %ymm13
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm13, %ymm13
vmovupd	%ymm5, -224(%rax,%rdx,8)
vmovupd	%ymm6, -192(%rax,%rdx,8)
vmovupd	%ymm7, -160(%rax,%rdx,8)
vmovupd	%ymm13, -128(%rax,%rdx,8)
vpaddq	%ymm29, %ymm3, %ymm5
vpaddq	%ymm30, %ymm3, %ymm6
vpaddq	%ymm31, %ymm3, %ymm7
vpaddq	%ymm0, %ymm3, %ymm13
vpmullq	%ymm2, %ymm5, %ymm5
vpmullq	%ymm2, %ymm6, %ymm6
vpmullq	%ymm2, %ymm7, %ymm7
vpmullq	%ymm2, %ymm13, %ymm13
vcvtuqq2pd	%ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm13, %ymm13
vdivpd	%ymm4, %ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm13, %ymm13
vmovupd	%ymm5, -96(%rax,%rdx,8)
vmovupd	%ymm6, -64(%rax,%rdx,8)
vmovupd	%ymm7, -32(%rax,%rdx,8)
vmovupd	%ymm13, (%rax,%rdx,8)
subq	$-128, %rdx
vpaddq	%ymm1, %ymm3, %ymm3
jmp	LBB0_2
