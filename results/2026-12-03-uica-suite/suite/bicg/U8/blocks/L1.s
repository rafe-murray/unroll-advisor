vpsubq	%ymm2, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -224(%rax,%rdx,8)
vpaddq	%ymm7, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -192(%rax,%rdx,8)
vpaddq	%ymm8, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -160(%rax,%rdx,8)
cmpq	$1888, %rdx
je	LBB0_7
vpaddq	%ymm9, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -128(%rax,%rdx,8)
vpaddq	%ymm10, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -96(%rax,%rdx,8)
vpaddq	%ymm11, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -64(%rax,%rdx,8)
vpaddq	%ymm12, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, -32(%rax,%rdx,8)
vpaddq	%ymm13, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$11, %xmm18, %xmm18
vpmulld	%xmm5, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm6, %ymm17, %ymm17
vmovupd	%ymm17, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm14, %ymm16, %ymm16
jmp	LBB0_5
