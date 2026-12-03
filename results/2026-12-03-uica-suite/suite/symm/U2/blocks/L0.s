vpaddq	%ymm3, %ymm6, %ymm7
vpmovqd	%ymm7, %xmm7
vpmuludq	%xmm7, %xmm13, %xmm8
vpsrlq	$32, %xmm7, %xmm9
vpmuludq	%xmm13, %xmm9, %xmm9
vpermt2d	%xmm9, %xmm14, %xmm8
vpsubq	%ymm6, %ymm4, %ymm9
vpsrld	$5, %xmm8, %xmm8
vpmovqd	%ymm9, %xmm9
vpmuludq	%xmm13, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm13, %xmm11, %xmm11
vpmulld	%xmm15, %xmm8, %xmm8
vpermt2d	%xmm11, %xmm14, %xmm10
vpsrld	$5, %xmm10, %xmm10
vpmulld	%xmm15, %xmm10, %xmm10
vpaddq	%ymm5, %ymm6, %ymm11
vpsubd	%xmm8, %xmm7, %xmm7
vpmovqd	%ymm11, %xmm8
vpmuludq	%xmm13, %xmm8, %xmm11
vpsrlq	$32, %xmm8, %xmm12
vpmuludq	%xmm13, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm14, %xmm11
vpsubd	%xmm10, %xmm9, %xmm10
vpsrld	$5, %xmm11, %xmm11
vpmulld	%xmm15, %xmm11, %xmm11
vpsubd	%xmm2, %xmm9, %xmm9
vpmuludq	%xmm13, %xmm9, %xmm12
vpsubd	%xmm11, %xmm8, %xmm8
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm13, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm14, %xmm12
vcvtdq2pd	%xmm7, %ymm7
vdivpd	%ymm16, %ymm7, %ymm7
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm8, %ymm8
vmovupd	%ymm7, -32(%rcx,%rbx,8)
vdivpd	%ymm16, %ymm10, %ymm7
vpsrld	$5, %xmm12, %xmm10
vpmulld	%xmm15, %xmm10, %xmm10
vmovupd	%ymm7, -32(%rdx,%rbx,8)
vdivpd	%ymm16, %ymm8, %ymm7
vpsubd	%xmm10, %xmm9, %xmm8
vcvtdq2pd	%xmm8, %ymm8
vmovupd	%ymm7, (%rcx,%rbx,8)
vdivpd	%ymm16, %ymm8, %ymm7
vmovupd	%ymm7, (%rdx,%rbx,8)
addq	$8, %rbx
vpaddq	%ymm17, %ymm6, %ymm6
cmpq	$1200, %rbx
jne	LBB0_5
