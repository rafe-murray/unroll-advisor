vpsubq	%ymm3, %ymm8, %ymm9
vpmullq	%ymm7, %ymm9, %ymm9
vpmovqd	%ymm9, %xmm9
vpmuludq	%xmm4, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm0, %xmm10
vpsrld	$7, %xmm10, %xmm10
vpmulld	%xmm5, %xmm10, %xmm10
vpsubd	%xmm10, %xmm9, %xmm9
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm6, %ymm9, %ymm9
vmovupd	%ymm9, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm1, %ymm8, %ymm8
cmpq	$1200, %rdx
jne	LBB0_8
