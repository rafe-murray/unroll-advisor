vpaddq	%ymm4, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -224(%rdi,%rdx,8)
vpaddq	%ymm8, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -192(%rdi,%rdx,8)
vpaddq	%ymm9, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vpaddq	%ymm10, %ymm16, %ymm18
vpmullq	%ymm15, %ymm18, %ymm18
vmovupd	%ymm17, -160(%rdi,%rdx,8)
vpmovqd	%ymm18, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -128(%rdi,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_14
vpaddq	%ymm11, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -96(%rdi,%rdx,8)
vpaddq	%ymm12, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -64(%rdi,%rdx,8)
vpaddq	%ymm13, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -32(%rdi,%rdx,8)
vpaddq	%ymm14, %ymm16, %ymm17
vpmullq	%ymm15, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsrld	$5, %xmm19, %xmm18
vpmulld	%xmm6, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, (%rdi,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm1, %ymm16, %ymm16
jmp	LBB0_12
