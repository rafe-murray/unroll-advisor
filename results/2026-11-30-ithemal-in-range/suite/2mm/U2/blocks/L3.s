vpaddq	%ymm3, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsrld	$2, %xmm10, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm0, %xmm12
vpsrld	$5, %xmm12, %xmm11
vpaddq	%ymm7, %ymm9, %ymm12
vpmullq	%ymm8, %ymm12, %ymm12
vpmulld	%xmm5, %xmm11, %xmm11
vpmovqd	%ymm12, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm13
vpsubd	%xmm11, %xmm10, %xmm10
vpermt2d	%xmm13, %xmm0, %xmm14
vpsrld	$5, %xmm14, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vpsubd	%xmm11, %xmm12, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm10, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm11, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm9, %ymm9
cmpq	$1200, %rdx
jne	LBB0_16
