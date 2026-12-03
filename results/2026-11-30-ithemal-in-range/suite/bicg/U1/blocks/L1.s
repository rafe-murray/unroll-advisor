vpsubq	%ymm2, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm3, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm3, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm4, %xmm11
vpsrld	$11, %xmm11, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm10, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm7, %ymm9, %ymm9
cmpq	$1900, %rdx
jne	LBB0_4
