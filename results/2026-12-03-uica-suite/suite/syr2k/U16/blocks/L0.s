vpmullq	%ymm25, %ymm26, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -480(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -480(%rdx,%rbx,8)
vpaddq	%ymm31, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -448(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -448(%rdx,%rbx,8)
vpaddq	%ymm4, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -416(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -416(%rdx,%rbx,8)
vpaddq	%ymm5, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -384(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -384(%rdx,%rbx,8)
vpaddq	%ymm6, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -352(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -352(%rdx,%rbx,8)
vpaddq	%ymm7, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -320(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -320(%rdx,%rbx,8)
vpaddq	%ymm8, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -288(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -288(%rdx,%rbx,8)
vpaddq	%ymm9, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -256(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -256(%rdx,%rbx,8)
vpaddq	%ymm10, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -224(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -224(%rdx,%rbx,8)
vpaddq	%ymm11, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -192(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -192(%rdx,%rbx,8)
cmpq	$960, %rbx
je	LBB0_4
vpaddq	%ymm12, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -160(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -160(%rdx,%rbx,8)
vpaddq	%ymm13, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -128(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -128(%rdx,%rbx,8)
vpaddq	%ymm14, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -96(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -96(%rdx,%rbx,8)
vpaddq	%ymm15, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -64(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -64(%rdx,%rbx,8)
vpaddq	%ymm16, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, -32(%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, -32(%rdx,%rbx,8)
vpaddq	%ymm17, %ymm26, %ymm27
vpmullq	%ymm25, %ymm27, %ymm27
vpmovqd	%ymm27, %xmm27
vpsubd	%xmm24, %xmm27, %xmm28
vpmuludq	%xmm0, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm0, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm1, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm2, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm20, %ymm28, %ymm28
vmovupd	%ymm28, (%rcx,%rbx,8)
vpaddd	%xmm21, %xmm27, %xmm27
vpmuludq	%xmm22, %xmm27, %xmm28
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm1, %xmm28
vpsrld	$6, %xmm28, %xmm28
vpmulld	%xmm23, %xmm28, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm3, %ymm27, %ymm27
vmovupd	%ymm27, (%rdx,%rbx,8)
addq	$64, %rbx
vpaddq	LCPI0_24(%rip){1to4}, %ymm26, %ymm26
jmp	LBB0_10
