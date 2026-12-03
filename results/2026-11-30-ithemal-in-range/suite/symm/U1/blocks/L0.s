vpaddq	%ymm2, %ymm4, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm5, %xmm10, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm7, %xmm10, %xmm7
vpermt2d	%xmm7, %xmm11, %xmm6
vpsrld	$5, %xmm6, %xmm6
vpmulld	%xmm12, %xmm6, %xmm6
vpsubq	%ymm4, %ymm3, %ymm7
vpmovqd	%ymm7, %xmm7
vpmuludq	%xmm7, %xmm10, %xmm8
vpsrlq	$32, %xmm7, %xmm9
vpmuludq	%xmm10, %xmm9, %xmm9
vpsubd	%xmm6, %xmm5, %xmm5
vpermt2d	%xmm9, %xmm11, %xmm8
vpsrld	$5, %xmm8, %xmm6
vpmulld	%xmm12, %xmm6, %xmm6
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm13, %ymm5, %ymm5
vpsubd	%xmm6, %xmm7, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vmovupd	%ymm5, (%r8,%r10,8)
vdivpd	%ymm13, %ymm6, %ymm5
vmovupd	%ymm5, (%r9,%r10,8)
addq	$4, %r10
vpaddq	%ymm4, %ymm14, %ymm4
cmpq	$1200, %r10
jne	LBB0_5
