vpaddq	%ymm17, %ymm14, %ymm15
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm2
vpermt2d	%xmm2, %xmm5, %xmm16
vpsrld	$5, %xmm16, %xmm2
vpmulld	%xmm6, %xmm2, %xmm2
vpsubd	%xmm2, %xmm15, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -480(%rcx,%rbx,8)
vpsubq	%ymm14, %ymm18, %ymm2
vpmovqd	%ymm2, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm2
vpsrlq	$32, %xmm15, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm2
vpsrld	$5, %xmm2, %xmm2
vpmulld	%xmm6, %xmm2, %xmm2
vpsubd	%xmm2, %xmm15, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -480(%rdx,%rbx,8)
vpaddq	%ymm19, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm16
vpsrlq	$32, %xmm2, %xmm3
vpmuludq	%xmm4, %xmm3, %xmm3
vpermt2d	%xmm3, %xmm5, %xmm16
vpsrld	$5, %xmm16, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -448(%rcx,%rbx,8)
vpsubd	LCPI0_20(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -448(%rdx,%rbx,8)
vpaddq	%ymm20, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -416(%rcx,%rbx,8)
vpsubd	LCPI0_21(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -416(%rdx,%rbx,8)
vpaddq	%ymm21, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -384(%rcx,%rbx,8)
vpsubd	LCPI0_22(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -384(%rdx,%rbx,8)
vpaddq	%ymm22, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -352(%rcx,%rbx,8)
vpsubd	LCPI0_23(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -352(%rdx,%rbx,8)
vpaddq	%ymm23, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -320(%rcx,%rbx,8)
vpsubd	LCPI0_24(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -320(%rdx,%rbx,8)
vpaddq	%ymm24, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -288(%rcx,%rbx,8)
vpsubd	LCPI0_25(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -288(%rdx,%rbx,8)
vpaddq	%ymm25, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -256(%rcx,%rbx,8)
vpsubd	%xmm8, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -256(%rdx,%rbx,8)
vpaddq	%ymm26, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -224(%rcx,%rbx,8)
vpsubd	%xmm9, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -224(%rdx,%rbx,8)
vpaddq	%ymm27, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -192(%rcx,%rbx,8)
vpsubd	%xmm10, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -192(%rdx,%rbx,8)
vpaddq	%ymm28, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -160(%rcx,%rbx,8)
vpsubd	%xmm11, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -160(%rdx,%rbx,8)
vpaddq	%ymm29, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -128(%rcx,%rbx,8)
vpsubd	%xmm12, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -128(%rdx,%rbx,8)
cmpq	$1152, %rbx
je	LBB0_4
vpaddq	%ymm30, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpbroadcastd	LCPI0_16(%rip), %xmm4
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vmovdqa	LCPI0_17(%rip), %xmm5
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpbroadcastd	LCPI0_18(%rip), %xmm6
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vbroadcastsd	LCPI0_19(%rip), %ymm7
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -96(%rcx,%rbx,8)
vpsubd	LCPI0_31(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -96(%rdx,%rbx,8)
vpaddq	%ymm31, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -64(%rcx,%rbx,8)
vpsubd	LCPI0_32(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -64(%rdx,%rbx,8)
vpaddq	%ymm1, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -32(%rcx,%rbx,8)
vpsubd	LCPI0_33(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, -32(%rdx,%rbx,8)
vpaddq	%ymm13, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, (%rcx,%rbx,8)
vpsubd	LCPI0_34(%rip){1to4}, %xmm15, %xmm2
vpmuludq	%xmm4, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm5, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm6, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm7, %ymm2, %ymm2
vmovupd	%ymm2, (%rdx,%rbx,8)
addq	$64, %rbx
vpaddq	LCPI0_35(%rip){1to4}, %ymm14, %ymm14
jmp	LBB0_7
