vpaddq	%ymm7, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm1, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm1, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm2, %xmm11
vpand	%xmm3, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddq	%ymm8, %ymm9, %ymm13
vpaddd	%xmm11, %xmm12, %xmm11
vpmovqd	%ymm13, %xmm12
vpmuludq	%xmm1, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm1, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm2, %xmm13
vpsubd	%xmm11, %xmm10, %xmm10
vpand	%xmm3, %xmm13, %xmm11
vpsrld	$7, %xmm13, %xmm13
vpslld	$5, %xmm13, %xmm13
vpaddd	%xmm13, %xmm11, %xmm11
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm4, %ymm10, %ymm10
vpsubd	%xmm11, %xmm12, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm10, -32(%rdx,%rdi,8)
vdivpd	%ymm4, %ymm11, %ymm10
vmovupd	%ymm10, (%rdx,%rdi,8)
addq	$8, %rdi
vpaddq	%ymm5, %ymm9, %ymm9
cmpq	$160, %rdi
jne	LBB1_3
