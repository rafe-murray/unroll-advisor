vpsubq	%ymm24, %ymm18, %ymm0
vpmovqd	%ymm0, %xmm25
vpmuludq	%xmm1, %xmm25, %xmm0
vpsrlq	$32, %xmm25, %xmm13
vpmuludq	%xmm1, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm2, %xmm0
vpsrld	$7, %xmm0, %xmm0
vpmulld	%xmm3, %xmm0, %xmm0
vpsubd	%xmm0, %xmm25, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -224(%rcx,%r11,8)
vpsubd	%xmm5, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -192(%rcx,%r11,8)
vpsubd	%xmm6, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -160(%rcx,%r11,8)
vpsubd	%xmm7, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -128(%rcx,%r11,8)
cmpq	$1184, %r11
je	LBB0_17
vpsubd	%xmm8, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -96(%rcx,%r11,8)
vpsubd	%xmm9, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -64(%rcx,%r11,8)
vpsubd	%xmm10, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, -32(%rcx,%r11,8)
vpsubd	%xmm11, %xmm25, %xmm0
vpmuludq	%xmm1, %xmm0, %xmm13
vpsrlq	$32, %xmm0, %xmm17
vpmuludq	%xmm1, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm4, %ymm0, %ymm0
vmovupd	%ymm0, (%rcx,%r11,8)
addq	$32, %r11
vpaddq	%ymm12, %ymm24, %ymm24
jmp	LBB0_15
