vpmullq	%ymm18, %ymm19, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -224(%r8,%rdx,8)
vpaddq	%ymm10, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -192(%r8,%rdx,8)
vpaddq	%ymm11, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -160(%r8,%rdx,8)
vpaddq	%ymm12, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -128(%r8,%rdx,8)
cmpq	$1984, %rdx
je	LBB0_4
vpaddq	%ymm13, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -96(%r8,%rdx,8)
vpaddq	%ymm14, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -64(%r8,%rdx,8)
vpaddq	%ymm15, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, -32(%r8,%rdx,8)
vpaddq	%ymm16, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm6, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm6, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm7, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm8, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm9, %ymm20, %ymm20
vmovupd	%ymm20, (%r8,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm17, %ymm19, %ymm19
jmp	LBB0_2
