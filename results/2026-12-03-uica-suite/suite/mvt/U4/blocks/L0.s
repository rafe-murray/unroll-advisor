vpmullq	%ymm11, %ymm12, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$7, %xmm14, %xmm14
vpaddq	%ymm7, %ymm12, %ymm15
vpmullq	%ymm11, %ymm15, %ymm15
vpmulld	%xmm5, %xmm14, %xmm14
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm4, %xmm16
vpsrld	$7, %xmm16, %xmm16
vpaddq	%ymm8, %ymm12, %ymm17
vpmullq	%ymm11, %ymm17, %ymm17
vpmulld	%xmm5, %xmm16, %xmm16
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vpsubd	%xmm14, %xmm13, %xmm13
vpermt2d	%xmm19, %xmm4, %xmm18
vpsrld	$7, %xmm18, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vpaddq	%ymm9, %ymm12, %ymm18
vpsubd	%xmm16, %xmm15, %xmm15
vpmullq	%ymm11, %ymm18, %ymm16
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm18
vpsubd	%xmm14, %xmm17, %xmm14
vpsrlq	$32, %xmm16, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm4, %xmm18
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm13, %ymm13
vcvtdq2pd	%xmm15, %ymm15
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm13, -96(%rbx,%rdx,8)
vdivpd	%ymm6, %ymm15, %ymm13
vpsrld	$7, %xmm18, %xmm15
vpmulld	%xmm5, %xmm15, %xmm15
vmovupd	%ymm13, -64(%rbx,%rdx,8)
vdivpd	%ymm6, %ymm14, %ymm13
vpsubd	%xmm15, %xmm16, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm13, -32(%rbx,%rdx,8)
vdivpd	%ymm6, %ymm14, %ymm13
vmovupd	%ymm13, (%rbx,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm10, %ymm12, %ymm12
cmpq	$2000, %rdx
jne	LBB0_2
