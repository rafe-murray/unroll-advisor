vpaddq	%ymm4, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpsrld	$2, %xmm13, %xmm14
vpmuludq	%xmm5, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm14
vpaddq	%ymm8, %ymm12, %ymm16
vpmullq	%ymm11, %ymm16, %ymm16
vpmuludq	%xmm5, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm0, %xmm15
vpmovqd	%ymm16, %xmm14
vpsrld	$2, %xmm14, %xmm16
vpmuludq	%xmm5, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm16
vpsrld	$5, %xmm15, %xmm15
vpmuludq	%xmm5, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm17
vpsrld	$5, %xmm17, %xmm16
vpaddq	%ymm9, %ymm12, %ymm17
vpmulld	%xmm6, %xmm15, %xmm15
vpmullq	%ymm11, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vpmulld	%xmm6, %xmm16, %xmm16
vpsrld	$2, %xmm17, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm0, %xmm19
vpsubd	%xmm15, %xmm13, %xmm13
vpsrld	$5, %xmm19, %xmm15
vpaddq	%ymm10, %ymm12, %ymm18
vpmullq	%ymm11, %ymm18, %ymm18
vpsubd	%xmm16, %xmm14, %xmm14
vpmulld	%xmm6, %xmm15, %xmm15
vpmovqd	%ymm18, %xmm16
vpsrld	$2, %xmm16, %xmm18
vpmuludq	%xmm5, %xmm18, %xmm19
vpsubd	%xmm15, %xmm17, %xmm15
vpsrlq	$32, %xmm18, %xmm17
vpmuludq	%xmm5, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm0, %xmm19
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm15, %ymm15
vmovupd	%ymm13, -96(%rdi,%rdx,8)
vdivpd	%ymm7, %ymm14, %ymm13
vpsrld	$5, %xmm19, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vmovupd	%ymm13, -64(%rdi,%rdx,8)
vdivpd	%ymm7, %ymm15, %ymm13
vpsubd	%xmm14, %xmm16, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm13, -32(%rdi,%rdx,8)
vdivpd	%ymm7, %ymm14, %ymm13
vmovupd	%ymm13, (%rdi,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm12, %ymm12
cmpq	$1200, %rdx
jne	LBB0_12
