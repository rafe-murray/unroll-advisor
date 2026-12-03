vpmullq	%ymm14, %ymm15, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -224(%rsi,%rdx,8)
vpaddq	%ymm7, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vpaddq	%ymm8, %ymm15, %ymm17
vpmullq	%ymm14, %ymm17, %ymm17
vmovupd	%ymm16, -192(%rsi,%rdx,8)
vpmovqd	%ymm17, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -160(%rsi,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_4
vpaddq	%ymm9, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vpaddq	%ymm10, %ymm15, %ymm17
vpmullq	%ymm14, %ymm17, %ymm17
vmovupd	%ymm16, -128(%rsi,%rdx,8)
vpmovqd	%ymm17, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -96(%rsi,%rdx,8)
vpaddq	%ymm11, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -64(%rsi,%rdx,8)
vpaddq	%ymm12, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, -32(%rsi,%rdx,8)
vpaddq	%ymm13, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm3, %xmm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$8, %xmm17, %xmm17
vpmulld	%xmm5, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm6, %ymm16, %ymm16
vmovupd	%ymm16, (%rsi,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm1, %ymm15, %ymm15
jmp	LBB0_2
