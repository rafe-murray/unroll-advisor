vpaddq	%ymm3, %ymm8, %ymm9
vpmullq	%ymm7, %ymm9, %ymm9
vpmovqd	%ymm9, %xmm9
vpsrld	$2, %xmm9, %xmm10
vpmuludq	%xmm4, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm10
vpmuludq	%xmm4, %xmm10, %xmm10
vpermt2d	%xmm10, %xmm0, %xmm11
vpsrld	$5, %xmm11, %xmm10
vpmulld	%xmm5, %xmm10, %xmm10
vpsubd	%xmm10, %xmm9, %xmm9
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm6, %ymm9, %ymm9
vmovupd	%ymm9, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm1, %ymm8, %ymm8
cmpq	$1100, %rdx
jne	LBB0_14
