vpaddq	%ymm5, %ymm10, %ymm11
vpmovqd	%ymm11, %xmm13
vpmuludq	%xmm24, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm11
vpmuludq	%xmm24, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm25, %xmm14
vpsubq	%ymm10, %ymm6, %ymm11
vpmovqd	%ymm11, %xmm11
vpmuludq	%xmm24, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm15
vpmuludq	%xmm24, %xmm15, %xmm15
vpsrld	$5, %xmm14, %xmm14
vpermt2d	%xmm15, %xmm25, %xmm12
vpaddq	%ymm7, %ymm10, %ymm15
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm24, %xmm15, %xmm16
vpmulld	%xmm26, %xmm14, %xmm14
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm24, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm25, %xmm16
vpsrld	$5, %xmm16, %xmm16
vpmulld	%xmm26, %xmm16, %xmm16
vpsubd	%xmm2, %xmm11, %xmm17
vpmuludq	%xmm24, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm24, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm25, %xmm18
vpsrld	$5, %xmm18, %xmm18
vpaddq	%ymm8, %ymm10, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm24, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmulld	%xmm26, %xmm18, %xmm18
vpmuludq	%xmm24, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm25, %xmm20
vpsrld	$5, %xmm20, %xmm20
vpmulld	%xmm26, %xmm20, %xmm20
vpsubd	%xmm14, %xmm13, %xmm13
vpsubd	%xmm16, %xmm15, %xmm14
vpsubd	%xmm3, %xmm11, %xmm15
vpmuludq	%xmm24, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm21
vpmuludq	%xmm24, %xmm21, %xmm21
vpsubd	%xmm20, %xmm19, %xmm19
vpermt2d	%xmm21, %xmm25, %xmm16
vpaddq	%ymm9, %ymm10, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm24, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpsubd	%xmm18, %xmm17, %xmm17
vpmuludq	%xmm24, %xmm22, %xmm18
vpermt2d	%xmm18, %xmm25, %xmm21
vpsrld	$5, %xmm16, %xmm16
vpmulld	%xmm26, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm13, %ymm13
vpsrld	$5, %xmm12, %xmm12
vpmulld	%xmm26, %xmm12, %xmm12
vdivpd	%ymm27, %ymm13, %ymm13
vpsubd	%xmm12, %xmm11, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm27, %ymm12, %ymm12
vpsrld	$5, %xmm21, %xmm16
vpmulld	%xmm26, %xmm16, %xmm16
vpsubd	%xmm16, %xmm20, %xmm16
vmovupd	%ymm13, -96(%rcx,%rbx,8)
vpsubd	%xmm4, %xmm11, %xmm11
vpmuludq	%xmm24, %xmm11, %xmm13
vpsrlq	$32, %xmm11, %xmm18
vpmuludq	%xmm24, %xmm18, %xmm18
vmovupd	%ymm12, -96(%rdx,%rbx,8)
vpermt2d	%xmm18, %xmm25, %xmm13
vdivpd	%ymm27, %ymm14, %ymm12
vcvtdq2pd	%xmm17, %ymm14
vmovupd	%ymm12, -64(%rcx,%rbx,8)
vdivpd	%ymm27, %ymm14, %ymm12
vcvtdq2pd	%xmm19, %ymm14
vdivpd	%ymm27, %ymm14, %ymm14
vmovupd	%ymm12, -64(%rdx,%rbx,8)
vcvtdq2pd	%xmm15, %ymm12
vcvtdq2pd	%xmm16, %ymm15
vmovupd	%ymm14, -32(%rcx,%rbx,8)
vdivpd	%ymm27, %ymm12, %ymm12
vpsrld	$5, %xmm13, %xmm13
vpmulld	%xmm26, %xmm13, %xmm13
vmovupd	%ymm12, -32(%rdx,%rbx,8)
vdivpd	%ymm27, %ymm15, %ymm12
vpsubd	%xmm13, %xmm11, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm12, (%rcx,%rbx,8)
vdivpd	%ymm27, %ymm11, %ymm11
vmovupd	%ymm11, (%rdx,%rbx,8)
addq	$16, %rbx
vpaddq	%ymm28, %ymm10, %ymm10
cmpq	$1200, %rbx
jne	LBB0_5
