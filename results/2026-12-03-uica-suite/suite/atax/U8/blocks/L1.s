vpaddq	%ymm13, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -224(%rax,%rdx,8)
vpaddq	%ymm14, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -192(%rax,%rdx,8)
vpaddq	%ymm15, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -160(%rax,%rdx,8)
vpaddq	%ymm16, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -128(%rax,%rdx,8)
vpaddq	%ymm17, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -96(%rax,%rdx,8)
cmpq	$2080, %rdx
je	LBB0_7
vpaddq	%ymm18, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -64(%rax,%rdx,8)
vpaddq	%ymm19, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, -32(%rax,%rdx,8)
vpaddq	%ymm20, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm8, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm8, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm9, %xmm23
vpsrld	$11, %xmm23, %xmm23
vpmulld	%xmm10, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm11, %ymm22, %ymm22
vmovupd	%ymm22, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm12, %ymm21, %ymm21
jmp	LBB0_5
