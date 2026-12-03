vpsubq	%ymm16, %ymm15, %ymm17
vpmovqd	%ymm17, %xmm17
vpaddd	%xmm17, %xmm17, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -992(%rax,%r13,8)
vpsubd	%xmm7, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -960(%rax,%r13,8)
vpsubd	%xmm8, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -928(%rax,%r13,8)
vpsubd	%xmm4, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -896(%rax,%r13,8)
vpsubd	%xmm11, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -864(%rax,%r13,8)
vpsubd	%xmm10, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -832(%rax,%r13,8)
vpsubd	LCPI0_8(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -800(%rax,%r13,8)
vpsubd	%xmm22, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -768(%rax,%r13,8)
vpsubd	%xmm23, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -736(%rax,%r13,8)
vpsubd	%xmm24, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -704(%rax,%r13,8)
vpsubd	%xmm25, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -672(%rax,%r13,8)
vpsubd	%xmm26, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -640(%rax,%r13,8)
vpsubd	%xmm27, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -608(%rax,%r13,8)
vpsubd	%xmm28, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -576(%rax,%r13,8)
vpsubd	%xmm29, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -544(%rax,%r13,8)
vpsubd	%xmm30, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -512(%rax,%r13,8)
vpsubd	%xmm31, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -480(%rax,%r13,8)
vpsubd	LCPI0_19(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -448(%rax,%r13,8)
vpsubd	LCPI0_20(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -416(%rax,%r13,8)
vpsubd	LCPI0_21(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -384(%rax,%r13,8)
vpsubd	LCPI0_22(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -352(%rax,%r13,8)
vpsubd	LCPI0_23(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -320(%rax,%r13,8)
vpsubd	%xmm13, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -288(%rax,%r13,8)
vpsubd	%xmm14, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -256(%rax,%r13,8)
vpsubd	LCPI0_26(%rip){1to4}, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -224(%rax,%r13,8)
vpsubd	%xmm12, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -192(%rax,%r13,8)
vpsubd	%xmm20, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -160(%rax,%r13,8)
vpsubd	%xmm6, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -128(%rax,%r13,8)
vpsubd	%xmm21, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -96(%rax,%r13,8)
vpsubd	%xmm19, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -64(%rax,%r13,8)
vpsubd	%xmm1, %xmm17, %xmm18
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm2, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm3, %ymm18, %ymm18
vmovupd	%ymm18, -32(%rax,%r13,8)
vpsubd	%xmm5, %xmm17, %xmm17
vpaddd	%xmm17, %xmm17, %xmm17
vpaddd	%xmm2, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm3, %ymm17, %ymm17
vmovupd	%ymm17, (%rax,%r13,8)
subq	$-128, %r13
vpaddq	%ymm9, %ymm16, %ymm16
addq	$-8, %r9
jne	LBB0_8
