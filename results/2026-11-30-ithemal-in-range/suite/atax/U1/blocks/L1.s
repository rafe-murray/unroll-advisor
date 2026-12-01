vpaddq	%ymm6, %ymm7, %ymm8
vpmovqd	%ymm8, %xmm8
vpmuludq	%xmm1, %xmm8, %xmm9
vpsrlq	$32, %xmm8, %xmm10
vpmuludq	%xmm1, %xmm10, %xmm10
vpermt2d	%xmm10, %xmm2, %xmm9
vpsrld	$11, %xmm9, %xmm9
vpmulld	%xmm3, %xmm9, %xmm9
vpsubd	%xmm9, %xmm8, %xmm8
vcvtdq2pd	%xmm8, %ymm8
vdivpd	%ymm4, %ymm8, %ymm8
vmovupd	%ymm8, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm5, %ymm7, %ymm7
cmpq	$2100, %rdx
jne	LBB0_4
