vpsubq	%ymm3, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpaddq	%ymm7, %ymm11, %ymm15
vpermt2d	%xmm14, %xmm0, %xmm13
vpmullq	%ymm10, %ymm15, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm15
vpsrld	$7, %xmm13, %xmm13
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm5, %xmm13, %xmm13
vpaddq	%ymm8, %ymm11, %ymm16
vpmullq	%ymm10, %ymm16, %ymm16
vpmulld	%xmm5, %xmm15, %xmm15
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpsubd	%xmm13, %xmm12, %xmm12
vpermt2d	%xmm18, %xmm0, %xmm17
vpsrld	$7, %xmm17, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpaddq	%ymm9, %ymm11, %ymm17
vpsubd	%xmm15, %xmm14, %xmm14
vpmullq	%ymm10, %ymm17, %ymm15
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm17
vpsubd	%xmm13, %xmm16, %xmm13
vpsrlq	$32, %xmm15, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm17
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm12, -96(%rax,%rdx,8)
vdivpd	%ymm6, %ymm14, %ymm12
vpsrld	$7, %xmm17, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vmovupd	%ymm12, -64(%rax,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm12
vpsubd	%xmm14, %xmm15, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm12, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm12
vmovupd	%ymm12, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm11, %ymm11
cmpq	$1200, %rdx
jne	LBB0_7
