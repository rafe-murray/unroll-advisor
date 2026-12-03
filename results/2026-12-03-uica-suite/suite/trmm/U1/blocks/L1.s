vpsubq	%ymm11, %ymm10, %ymm12
vpmovqd	%ymm12, %xmm12
vpmuludq	%xmm1, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm1, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm2, %xmm13
vpsrld	$7, %xmm13, %xmm13
vpmulld	%xmm3, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm4, %ymm12, %ymm12
vmovupd	%ymm12, (%rsi,%r9,8)
addq	$4, %r9
vpaddq	%ymm5, %ymm11, %ymm11
cmpq	$1200, %r9
jne	LBB0_10
