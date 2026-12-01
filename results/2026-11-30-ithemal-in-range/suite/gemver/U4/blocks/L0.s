vpmullq	%ymm14, %ymm15, %ymm16
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm6, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm6, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm7, %xmm17
vpsrld	$7, %xmm17, %xmm17
vpaddq	%ymm10, %ymm15, %ymm18
vpmullq	%ymm14, %ymm18, %ymm18
vpmulld	%xmm8, %xmm17, %xmm17
vpmovqd	%ymm18, %xmm18
vpmuludq	%xmm6, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm7, %xmm19
vpsrld	$7, %xmm19, %xmm19
vpaddq	%ymm11, %ymm15, %ymm20
vpmullq	%ymm14, %ymm20, %ymm20
vpmulld	%xmm8, %xmm19, %xmm19
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpsubd	%xmm17, %xmm16, %xmm16
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm17
vpmulld	%xmm8, %xmm17, %xmm17
vpaddq	%ymm12, %ymm15, %ymm21
vpsubd	%xmm19, %xmm18, %xmm18
vpmullq	%ymm14, %ymm21, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm6, %xmm19, %xmm21
vpsubd	%xmm17, %xmm20, %xmm17
vpsrlq	$32, %xmm19, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm7, %xmm21
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm9, %ymm16, %ymm16
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm17, %ymm17
vmovupd	%ymm16, -96(%r8,%rdx,8)
vdivpd	%ymm9, %ymm18, %ymm16
vpsrld	$7, %xmm21, %xmm18
vpmulld	%xmm8, %xmm18, %xmm18
vmovupd	%ymm16, -64(%r8,%rdx,8)
vdivpd	%ymm9, %ymm17, %ymm16
vpsubd	%xmm18, %xmm19, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vmovupd	%ymm16, -32(%r8,%rdx,8)
vdivpd	%ymm9, %ymm17, %ymm16
vmovupd	%ymm16, (%r8,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm13, %ymm15, %ymm15
cmpq	$2000, %rdx
jne	LBB0_2
