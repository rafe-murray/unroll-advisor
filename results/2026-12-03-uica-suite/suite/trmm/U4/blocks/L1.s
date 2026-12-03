vpsubq	%ymm17, %ymm16, %ymm18
vpmovqd	%ymm18, %xmm18
vpmuludq	%xmm1, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm20
vpmuludq	%xmm1, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm2, %xmm19
vpsubd	%xmm5, %xmm18, %xmm20
vpmuludq	%xmm1, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm1, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm2, %xmm21
vpsrld	$7, %xmm19, %xmm19
vpsubd	%xmm6, %xmm18, %xmm22
vpmuludq	%xmm1, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm1, %xmm24, %xmm24
vpmulld	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm24, %xmm2, %xmm23
vpsubd	%xmm19, %xmm18, %xmm19
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm3, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vpsrld	$7, %xmm23, %xmm21
vpmulld	%xmm3, %xmm21, %xmm21
vpsubd	%xmm7, %xmm18, %xmm18
vpmuludq	%xmm1, %xmm18, %xmm23
vpsubd	%xmm21, %xmm22, %xmm21
vpsrlq	$32, %xmm18, %xmm22
vpmuludq	%xmm1, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm2, %xmm23
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm4, %ymm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm21, %ymm21
vmovupd	%ymm19, -96(%rcx,%r11,8)
vdivpd	%ymm4, %ymm20, %ymm19
vpsrld	$7, %xmm23, %xmm20
vpmulld	%xmm3, %xmm20, %xmm20
vmovupd	%ymm19, -64(%rcx,%r11,8)
vdivpd	%ymm4, %ymm21, %ymm19
vpsubd	%xmm20, %xmm18, %xmm18
vcvtdq2pd	%xmm18, %ymm18
vmovupd	%ymm19, -32(%rcx,%r11,8)
vdivpd	%ymm4, %ymm18, %ymm18
vmovupd	%ymm18, (%rcx,%r11,8)
addq	$16, %r11
vpaddq	%ymm8, %ymm17, %ymm17
cmpq	$1200, %r11
jne	LBB0_15
