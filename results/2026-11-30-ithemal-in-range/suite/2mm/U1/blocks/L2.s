vpaddq	%ymm4, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vpmovqd	%ymm11, %xmm11
vpor	%xmm2, %xmm11, %xmm11
vpmuludq	%xmm5, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm12
vpsrld	$7, %xmm12, %xmm12
vpmulld	%xmm6, %xmm12, %xmm12
vpsubd	%xmm12, %xmm11, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm7, %ymm11, %ymm11
vmovupd	%ymm11, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm1, %ymm10, %ymm10
cmpq	$1200, %rdx
jne	LBB0_14
