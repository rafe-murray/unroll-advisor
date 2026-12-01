vpmullq	%ymm6, %ymm7, %ymm8
vpmovqd	%ymm8, %xmm8
vpaddd	%xmm2, %xmm8, %xmm8
vpmuludq	%xmm3, %xmm8, %xmm9
vpsrlq	$32, %xmm8, %xmm10
vpmuludq	%xmm3, %xmm10, %xmm10
vpermt2d	%xmm10, %xmm0, %xmm9
vpsrld	$6, %xmm9, %xmm9
vpmulld	%xmm4, %xmm9, %xmm9
vpsubd	%xmm9, %xmm8, %xmm8
vcvtdq2pd	%xmm8, %ymm8
vdivpd	%ymm5, %ymm8, %ymm8
vmovupd	%ymm8, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm7, %ymm12, %ymm7
cmpq	$1200, %rdx
jne	LBB0_8
