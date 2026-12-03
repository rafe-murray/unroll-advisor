vpaddq	%ymm0, %ymm1, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm2, %xmm10, %xmm3
vpsrlq	$32, %xmm2, %xmm4
vpmuludq	%xmm4, %xmm10, %xmm4
vpermt2d	%xmm4, %xmm11, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	%xmm12, %xmm3, %xmm3
vpsubd	%xmm3, %xmm2, %xmm2
vcvtdq2pd	%xmm2, %ymm2
vdivpd	%ymm13, %ymm2, %ymm2
vmovupd	%ymm2, (%r14,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm1, %ymm14, %ymm1
cmpq	%rdx, %rcx
jne	LBB0_12
