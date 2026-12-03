vpaddq	%ymm3, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpsubd	%xmm4, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpaddq	%ymm8, %ymm12, %ymm16
vpmullq	%ymm11, %ymm16, %ymm16
vpmuludq	%xmm5, %xmm15, %xmm15
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm4, %xmm16, %xmm16
vpmuludq	%xmm5, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm15, %xmm0, %xmm14
vpaddq	%ymm9, %ymm12, %ymm15
vpmullq	%ymm11, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpermt2d	%xmm18, %xmm0, %xmm17
vpsubd	%xmm4, %xmm15, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm18
vpsrlq	$32, %xmm15, %xmm19
vpmuludq	%xmm5, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm0, %xmm18
vpsrld	$7, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsrld	$7, %xmm17, %xmm17
vpmulld	%xmm6, %xmm17, %xmm17
vpsubd	%xmm14, %xmm13, %xmm13
vpsrld	$7, %xmm18, %xmm14
vpaddq	%ymm10, %ymm12, %ymm18
vpmullq	%ymm11, %ymm18, %ymm18
vpsubd	%xmm17, %xmm16, %xmm16
vpmulld	%xmm6, %xmm14, %xmm14
vpmovqd	%ymm18, %xmm17
vpsubd	%xmm4, %xmm17, %xmm17
vpmuludq	%xmm5, %xmm17, %xmm18
vpsubd	%xmm14, %xmm15, %xmm14
vpsrlq	$32, %xmm17, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm18
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vcvtdq2pd	%xmm16, %ymm15
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm13, -96(%rsi,%rdx,8)
vdivpd	%ymm7, %ymm15, %ymm13
vpsrld	$7, %xmm18, %xmm15
vpmulld	%xmm6, %xmm15, %xmm15
vmovupd	%ymm13, -64(%rsi,%rdx,8)
vdivpd	%ymm7, %ymm14, %ymm13
vpsubd	%xmm15, %xmm17, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm13, -32(%rsi,%rdx,8)
vdivpd	%ymm7, %ymm14, %ymm13
vmovupd	%ymm13, (%rsi,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm12, %ymm12
cmpq	$1200, %rdx
jne	LBB0_12
