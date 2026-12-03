vpaddq	%ymm3, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -480(%rsi,%rdx,8)
vpaddq	%ymm7, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -448(%rsi,%rdx,8)
vpaddq	%ymm8, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm9, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -416(%rsi,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -384(%rsi,%rdx,8)
vpaddq	%ymm10, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -352(%rsi,%rdx,8)
vpaddq	%ymm11, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -320(%rsi,%rdx,8)
vpaddq	%ymm12, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm13, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -288(%rsi,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -256(%rsi,%rdx,8)
vpaddq	%ymm14, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -224(%rsi,%rdx,8)
vpaddq	%ymm15, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -192(%rsi,%rdx,8)
vpaddq	%ymm16, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm17, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -160(%rsi,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -128(%rsi,%rdx,8)
cmpq	$1152, %rdx
je	LBB0_19
vpaddq	%ymm18, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -96(%rsi,%rdx,8)
vpaddq	%ymm19, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -64(%rsi,%rdx,8)
vpaddq	%ymm20, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -32(%rsi,%rdx,8)
vpaddq	%ymm21, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsrld	$2, %xmm24, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm25
vpmuludq	%xmm4, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm0, %xmm26
vpsrld	$5, %xmm26, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, (%rsi,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm1, %ymm23, %ymm23
jmp	LBB0_17
