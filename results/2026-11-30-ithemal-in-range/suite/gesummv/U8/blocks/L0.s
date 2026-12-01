vpmullq	%ymm18, %ymm19, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -224(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -224(%rdx,%r10,8)
vpaddq	%ymm9, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -192(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -192(%rdx,%r10,8)
vpaddq	%ymm10, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -160(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -160(%rdx,%r10,8)
vpaddq	%ymm11, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -128(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -128(%rdx,%r10,8)
vpaddq	%ymm12, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -96(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rdx,%r10,8)
cmpq	$1280, %r10
je	LBB0_4
vpaddq	%ymm13, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -64(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rdx,%r10,8)
vpaddq	%ymm14, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, -32(%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rdx,%r10,8)
vpaddq	%ymm16, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpsubd	%xmm15, %xmm20, %xmm21
vpmuludq	%xmm2, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm2, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm3, %xmm22
vpsrld	$10, %xmm22, %xmm22
vpmulld	%xmm4, %xmm22, %xmm22
vpsubd	%xmm22, %xmm21, %xmm21
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm7, %ymm21, %ymm21
vmovupd	%ymm21, (%rcx,%r10,8)
vpaddd	%xmm8, %xmm20, %xmm20
vpmuludq	%xmm2, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm2, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm3, %xmm21
vpsrld	$10, %xmm21, %xmm21
vpmulld	%xmm4, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm20, (%rdx,%r10,8)
addq	$32, %r10
vpaddq	%ymm17, %ymm19, %ymm19
jmp	LBB0_10
