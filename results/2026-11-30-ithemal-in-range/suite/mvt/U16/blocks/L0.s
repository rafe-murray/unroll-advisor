vpmullq	%ymm23, %ymm24, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -480(%rbx,%rdx,8)
vpaddq	%ymm7, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -448(%rbx,%rdx,8)
vpaddq	%ymm8, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -416(%rbx,%rdx,8)
vpaddq	%ymm9, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -384(%rbx,%rdx,8)
cmpq	$1984, %rdx
je	LBB0_4
vpaddq	%ymm10, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -352(%rbx,%rdx,8)
vpaddq	%ymm11, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -320(%rbx,%rdx,8)
vpaddq	%ymm12, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -288(%rbx,%rdx,8)
vpaddq	%ymm13, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -256(%rbx,%rdx,8)
vpaddq	%ymm14, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -224(%rbx,%rdx,8)
vpaddq	%ymm15, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -192(%rbx,%rdx,8)
vpaddq	%ymm16, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -160(%rbx,%rdx,8)
vpaddq	%ymm17, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -128(%rbx,%rdx,8)
vpaddq	%ymm18, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -96(%rbx,%rdx,8)
vpaddq	%ymm19, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -64(%rbx,%rdx,8)
vpaddq	%ymm20, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, -32(%rbx,%rdx,8)
vpaddq	%ymm21, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm3, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm3, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm4, %xmm26
vpsrld	$7, %xmm26, %xmm26
vpmulld	%xmm5, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm6, %ymm25, %ymm25
vmovupd	%ymm25, (%rbx,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm22, %ymm24, %ymm24
jmp	LBB0_2
