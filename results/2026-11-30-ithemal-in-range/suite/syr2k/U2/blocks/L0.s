vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpsubd	%xmm11, %xmm14, %xmm15
vpmuludq	%xmm0, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm0, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm1, %xmm16
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm17
vpsrlq	$32, %xmm14, %xmm18
vpmuludq	%xmm9, %xmm18, %xmm18
vpsrld	$7, %xmm16, %xmm16
vpaddq	%ymm4, %ymm13, %ymm19
vpmullq	%ymm12, %ymm19, %ymm19
vpmulld	%xmm2, %xmm16, %xmm16
vpermt2d	%xmm18, %xmm1, %xmm17
vpmovqd	%ymm19, %xmm18
vpsubd	%xmm11, %xmm18, %xmm19
vpmuludq	%xmm0, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpsubd	%xmm16, %xmm15, %xmm15
vpmuludq	%xmm0, %xmm21, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm20
vpsrld	$6, %xmm17, %xmm16
vpmulld	%xmm10, %xmm16, %xmm16
vpsubd	%xmm16, %xmm14, %xmm14
vpsrld	$7, %xmm20, %xmm16
vpmulld	%xmm2, %xmm16, %xmm16
vpaddd	%xmm8, %xmm18, %xmm17
vpmuludq	%xmm9, %xmm17, %xmm18
vpsubd	%xmm16, %xmm19, %xmm16
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm9, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm1, %xmm18
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm7, %ymm15, %ymm15
vcvtdq2pd	%xmm14, %ymm14
vcvtdq2pd	%xmm16, %ymm16
vmovupd	%ymm15, -32(%rcx,%r8,8)
vdivpd	%ymm3, %ymm14, %ymm14
vpsrld	$6, %xmm18, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vmovupd	%ymm14, -32(%rdx,%r8,8)
vdivpd	%ymm7, %ymm16, %ymm14
vpsubd	%xmm15, %xmm17, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vmovupd	%ymm14, (%rcx,%r8,8)
vdivpd	%ymm3, %ymm15, %ymm14
vmovupd	%ymm14, (%rdx,%r8,8)
addq	$8, %r8
vpaddq	%ymm22, %ymm13, %ymm13
cmpq	$1000, %r8
jne	LBB0_5
