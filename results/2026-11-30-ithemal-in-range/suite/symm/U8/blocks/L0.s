vpaddq	%ymm9, %ymm18, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm24, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm24, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm25, %xmm20
vpsrld	$5, %xmm20, %xmm20
vpmulld	%xmm26, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm27, %ymm19, %ymm19
vmovupd	%ymm19, -224(%rcx,%rbx,8)
vpsubq	%ymm18, %ymm10, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm24, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm24, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm25, %xmm20
vpsrld	$5, %xmm20, %xmm20
vpmulld	%xmm26, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -224(%rdx,%rbx,8)
vpaddq	%ymm11, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -192(%rcx,%rbx,8)
vpsubd	%xmm2, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -192(%rdx,%rbx,8)
vpaddq	%ymm12, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -160(%rcx,%rbx,8)
vpsubd	%xmm3, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -160(%rdx,%rbx,8)
vpaddq	%ymm13, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -128(%rcx,%rbx,8)
vpsubd	%xmm4, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -128(%rdx,%rbx,8)
cmpq	$1184, %rbx
je	LBB0_4
vpaddq	%ymm14, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rcx,%rbx,8)
vpsubd	%xmm5, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rdx,%rbx,8)
vpaddq	%ymm15, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rcx,%rbx,8)
vpsubd	%xmm6, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rdx,%rbx,8)
vpaddq	%ymm16, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rcx,%rbx,8)
vpsubd	%xmm7, %xmm19, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rdx,%rbx,8)
vpaddq	%ymm17, %ymm18, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm24, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm25, %xmm21
vpsrld	$5, %xmm21, %xmm21
vpmulld	%xmm26, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm27, %ymm20, %ymm20
vmovupd	%ymm20, (%rcx,%rbx,8)
vpsubd	%xmm8, %xmm19, %xmm19
vpmuludq	%xmm24, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm24, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm25, %xmm20
vpsrld	$5, %xmm20, %xmm20
vpmulld	%xmm26, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm27, %ymm19, %ymm19
vmovupd	%ymm19, (%rdx,%rbx,8)
addq	$32, %rbx
vpaddq	%ymm28, %ymm18, %ymm18
jmp	LBB0_7
