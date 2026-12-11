vpaddq	%ymm4, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpaddd	%xmm2, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$6, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vmovupd	%ymm10, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm1, %ymm9, %ymm9
cmpq	$1100, %rdx
jne	LBB0_20
