vpmullq	%ymm7, %ymm8, %ymm9
vpmovqd	%ymm9, %xmm9
vpor	%xmm2, %xmm9, %xmm9
vpmuludq	%xmm3, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm3, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm0, %xmm10
vpsrld	$7, %xmm10, %xmm10
vpmulld	%xmm4, %xmm10, %xmm10
vpsubd	%xmm10, %xmm9, %xmm9
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm5, %ymm9, %ymm9
vmovupd	%ymm9, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm12, %ymm8, %ymm8
cmpq	$1000, %rdx
jne	LBB0_2
