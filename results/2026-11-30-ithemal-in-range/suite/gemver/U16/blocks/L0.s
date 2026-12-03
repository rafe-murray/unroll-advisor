vpmullq	%ymm26, %ymm27, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -480(%r9,%rdx,8)
vpaddq	%ymm10, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -448(%r9,%rdx,8)
vpaddq	%ymm11, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -416(%r9,%rdx,8)
vpaddq	%ymm12, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -384(%r9,%rdx,8)
cmpq	$1984, %rdx
je	LBB0_4
vpaddq	%ymm13, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -352(%r9,%rdx,8)
vpaddq	%ymm14, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -320(%r9,%rdx,8)
vpaddq	%ymm15, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -288(%r9,%rdx,8)
vpaddq	%ymm16, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -256(%r9,%rdx,8)
vpaddq	%ymm17, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -224(%r9,%rdx,8)
vpaddq	%ymm18, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -192(%r9,%rdx,8)
vpaddq	%ymm19, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -160(%r9,%rdx,8)
vpaddq	%ymm20, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -128(%r9,%rdx,8)
vpaddq	%ymm21, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -96(%r9,%rdx,8)
vpaddq	%ymm22, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -64(%r9,%rdx,8)
vpaddq	%ymm23, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, -32(%r9,%rdx,8)
vpaddq	%ymm24, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm6, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm6, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm7, %xmm29
vpsrld	$7, %xmm29, %xmm29
vpmulld	%xmm8, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm9, %ymm28, %ymm28
vmovupd	%ymm28, (%r9,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm25, %ymm27, %ymm27
jmp	LBB0_2
