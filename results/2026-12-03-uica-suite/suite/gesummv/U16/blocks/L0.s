vpmullq	%ymm26, %ymm27, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -480(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -480(%rdx,%r10,8)
vpaddq	%ymm9, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -448(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -448(%rdx,%r10,8)
vpaddq	%ymm10, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -416(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -416(%rdx,%r10,8)
vpaddq	%ymm11, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -384(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -384(%rdx,%r10,8)
vpaddq	%ymm12, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -352(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -352(%rdx,%r10,8)
cmpq	$1280, %r10
je	LBB0_4
vpaddq	%ymm13, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -320(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -320(%rdx,%r10,8)
vpaddq	%ymm14, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -288(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -288(%rdx,%r10,8)
vpaddq	%ymm15, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -256(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -256(%rdx,%r10,8)
vpaddq	%ymm16, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -224(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -224(%rdx,%r10,8)
vpaddq	%ymm17, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -192(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -192(%rdx,%r10,8)
vpaddq	%ymm18, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -160(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -160(%rdx,%r10,8)
vpaddq	%ymm19, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -128(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -128(%rdx,%r10,8)
vpaddq	%ymm20, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -96(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -96(%rdx,%r10,8)
vpaddq	%ymm21, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -64(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -64(%rdx,%r10,8)
vpaddq	%ymm22, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, -32(%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, -32(%rdx,%r10,8)
vpaddq	%ymm24, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpsubd	%xmm23, %xmm28, %xmm29
vpmuludq	%xmm2, %xmm29, %xmm30
vpsrlq	$32, %xmm29, %xmm31
vpmuludq	%xmm2, %xmm31, %xmm31
vpermt2d	%xmm31, %xmm3, %xmm30
vpsrld	$10, %xmm30, %xmm30
vpmulld	%xmm4, %xmm30, %xmm30
vpsubd	%xmm30, %xmm29, %xmm29
vcvtdq2pd	%xmm29, %ymm29
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm29, (%rcx,%r10,8)
vpaddd	%xmm8, %xmm28, %xmm28
vpmuludq	%xmm2, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm2, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm3, %xmm29
vpsrld	$10, %xmm29, %xmm29
vpmulld	%xmm4, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm28, (%rdx,%r10,8)
addq	$64, %r10
vpaddq	%ymm25, %ymm27, %ymm27
jmp	LBB0_10
