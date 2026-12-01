vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm6, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm6, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm7, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpaddq	%ymm10, %ymm13, %ymm16
vpmullq	%ymm12, %ymm16, %ymm16
vpmulld	%xmm8, %xmm15, %xmm15
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm6, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm6, %xmm18, %xmm18
vpsubd	%xmm15, %xmm14, %xmm14
vpermt2d	%xmm18, %xmm7, %xmm17
vpsrld	$7, %xmm17, %xmm15
vpmulld	%xmm8, %xmm15, %xmm15
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm9, %ymm14, %ymm14
vpsubd	%xmm15, %xmm16, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vmovupd	%ymm14, -32(%r9,%rdx,8)
vdivpd	%ymm9, %ymm15, %ymm14
vmovupd	%ymm14, (%r9,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm11, %ymm13, %ymm13
cmpq	$2000, %rdx
jne	LBB0_2
