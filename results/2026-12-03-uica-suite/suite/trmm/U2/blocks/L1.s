vpsubq	%ymm13, %ymm12, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm1, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm1, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm2, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm3, %xmm15, %xmm15
vpsubd	%xmm5, %xmm14, %xmm16
vpmuludq	%xmm1, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm1, %xmm18, %xmm18
vpsubd	%xmm15, %xmm14, %xmm14
vpermt2d	%xmm18, %xmm2, %xmm17
vpsrld	$7, %xmm17, %xmm15
vpmulld	%xmm3, %xmm15, %xmm15
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm4, %ymm14, %ymm14
vpsubd	%xmm15, %xmm16, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vmovupd	%ymm14, -32(%rcx,%r11,8)
vdivpd	%ymm4, %ymm15, %ymm14
vmovupd	%ymm14, (%rcx,%r11,8)
addq	$8, %r11
vpaddq	%ymm6, %ymm13, %ymm13
cmpq	$1200, %r11
jne	LBB0_14
