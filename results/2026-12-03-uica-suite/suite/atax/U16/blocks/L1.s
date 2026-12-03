vpaddq	%ymm21, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -480(%rax,%rdx,8)
vpaddq	%ymm22, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -448(%rax,%rdx,8)
vpaddq	%ymm23, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -416(%rax,%rdx,8)
vpaddq	%ymm24, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -384(%rax,%rdx,8)
vpaddq	%ymm25, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -352(%rax,%rdx,8)
vpaddq	%ymm26, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -320(%rax,%rdx,8)
vpaddq	%ymm27, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -288(%rax,%rdx,8)
vpaddq	%ymm28, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -256(%rax,%rdx,8)
vpaddq	%ymm29, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -224(%rax,%rdx,8)
vpaddq	%ymm30, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -192(%rax,%rdx,8)
vpaddq	%ymm31, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -160(%rax,%rdx,8)
vpaddq	%ymm0, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -128(%rax,%rdx,8)
vpaddq	%ymm1, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -96(%rax,%rdx,8)
cmpq	$2048, %rdx
je	LBB0_7
vpaddq	%ymm2, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -64(%rax,%rdx,8)
vpaddq	%ymm3, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, -32(%rax,%rdx,8)
vpaddq	%ymm4, %ymm15, %ymm6
vpmovqd	%ymm6, %xmm6
vpmuludq	%xmm16, %xmm6, %xmm7
vpsrlq	$32, %xmm6, %xmm8
vpmuludq	%xmm16, %xmm8, %xmm8
vpermt2d	%xmm8, %xmm17, %xmm7
vpsrld	$11, %xmm7, %xmm7
vpmulld	%xmm18, %xmm7, %xmm7
vpsubd	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vdivpd	%ymm19, %ymm6, %ymm6
vmovupd	%ymm6, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm20, %ymm15, %ymm15
jmp	LBB0_5
