vpsubq	%ymm21, %ymm0, %ymm5
vpmovqd	%ymm5, %xmm25
vpmuludq	%xmm1, %xmm25, %xmm5
vpsrlq	$32, %xmm25, %xmm6
vpmuludq	%xmm1, %xmm6, %xmm6
vpermt2d	%xmm6, %xmm2, %xmm5
vpsrld	$7, %xmm5, %xmm5
vpmulld	%xmm3, %xmm5, %xmm5
vpsubd	%xmm5, %xmm25, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -480(%rcx,%r11,8)
vpsubd	%xmm9, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -448(%rcx,%r11,8)
vpsubd	%xmm10, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -416(%rcx,%r11,8)
vpsubd	%xmm11, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -384(%rcx,%r11,8)
vpsubd	%xmm12, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -352(%rcx,%r11,8)
vpsubd	%xmm13, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -320(%rcx,%r11,8)
vpsubd	%xmm16, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -288(%rcx,%r11,8)
vpsubd	%xmm17, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -256(%rcx,%r11,8)
vpsubd	%xmm18, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -224(%rcx,%r11,8)
vpsubd	%xmm19, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -192(%rcx,%r11,8)
vpsubd	%xmm14, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -160(%rcx,%r11,8)
vpsubd	%xmm15, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -128(%rcx,%r11,8)
cmpq	$1152, %r11
je	LBB0_17
vpsubd	%xmm26, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -96(%rcx,%r11,8)
vpsubd	%xmm27, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -64(%rcx,%r11,8)
vpsubd	%xmm29, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, -32(%rcx,%r11,8)
vpsubd	%xmm30, %xmm25, %xmm5
vpmuludq	%xmm1, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm1, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm2, %xmm6
vpsrld	$7, %xmm6, %xmm6
vpmulld	%xmm3, %xmm6, %xmm6
vpsubd	%xmm6, %xmm5, %xmm5
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm5, (%rcx,%r11,8)
addq	$64, %r11
vpaddq	%ymm20, %ymm21, %ymm21
jmp	LBB0_15
