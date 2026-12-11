vpmullq	%ymm11, %ymm12, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm6, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm6, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm7, %xmm14
vpsrld	$7, %xmm14, %xmm14
vpmulld	%xmm8, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm9, %ymm13, %ymm13
vmovupd	%ymm13, (%rcx,%rdx,8)
addq	$4, %rdx
vpaddq	%ymm10, %ymm12, %ymm12
cmpq	$2000, %rdx
jne	LBB0_2
