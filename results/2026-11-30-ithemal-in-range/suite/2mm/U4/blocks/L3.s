vpaddq	%ymm3, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpaddq	%ymm7, %ymm11, %ymm15
vpmullq	%ymm10, %ymm15, %ymm15
vpmuludq	%xmm4, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm14
vpmovqd	%ymm15, %xmm13
vpsrld	$2, %xmm13, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm15
vpsrld	$5, %xmm14, %xmm14
vpmuludq	%xmm4, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm16
vpsrld	$5, %xmm16, %xmm15
vpaddq	%ymm8, %ymm11, %ymm16
vpmulld	%xmm5, %xmm14, %xmm14
vpmullq	%ymm10, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpmulld	%xmm5, %xmm15, %xmm15
vpsrld	$2, %xmm16, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm18
vpsubd	%xmm14, %xmm12, %xmm12
vpsrld	$5, %xmm18, %xmm14
vpaddq	%ymm9, %ymm11, %ymm17
vpmullq	%ymm10, %ymm17, %ymm17
vpsubd	%xmm15, %xmm13, %xmm13
vpmulld	%xmm5, %xmm14, %xmm14
vpmovqd	%ymm17, %xmm15
vpsrld	$2, %xmm15, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm18
vpsubd	%xmm14, %xmm16, %xmm14
vpsrlq	$32, %xmm17, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm18
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm12, -96(%rsi,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm12
vpsrld	$5, %xmm18, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vmovupd	%ymm12, -64(%rsi,%rdx,8)
vdivpd	%ymm6, %ymm14, %ymm12
vpsubd	%xmm13, %xmm15, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm12, -32(%rsi,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm12
vmovupd	%ymm12, (%rsi,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm11, %ymm11
cmpq	$1200, %rdx
jne	LBB0_16
