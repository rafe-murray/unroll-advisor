vpaddq	%ymm3, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -224(%rsi,%rdx,8)
vpaddq	%ymm7, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -192(%rsi,%rdx,8)
vpaddq	%ymm8, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vpaddq	%ymm9, %ymm15, %ymm17
vpmullq	%ymm14, %ymm17, %ymm17
vmovupd	%ymm16, -160(%rsi,%rdx,8)
vpmovqd	%ymm17, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -128(%rsi,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_19
vpaddq	%ymm10, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -96(%rsi,%rdx,8)
vpaddq	%ymm11, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -64(%rsi,%rdx,8)
vpaddq	%ymm12, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -32(%rsi,%rdx,8)
vpaddq	%ymm13, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsrld	$5, %xmm18, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, (%rsi,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm1, %ymm15, %ymm15
jmp	LBB0_17
