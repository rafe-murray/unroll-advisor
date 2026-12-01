vpmullq	%ymm11, %ymm12, %ymm13
vpmovqd	%ymm13, %xmm13
vpsubd	%xmm8, %xmm13, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm3, %xmm15
vpsrld	$10, %xmm15, %xmm15
vpmulld	%xmm4, %xmm15, %xmm15
vpaddd	%xmm9, %xmm13, %xmm13
vpmuludq	%xmm2, %xmm13, %xmm16
vpsrlq	$32, %xmm13, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm17
vpsubd	%xmm15, %xmm14, %xmm14
vpermt2d	%xmm17, %xmm3, %xmm16
vpsrld	$10, %xmm16, %xmm15
vpmulld	%xmm4, %xmm15, %xmm15
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vpsubd	%xmm15, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm14, (%rsi,%r8,8)
vdivpd	%ymm7, %ymm13, %ymm13
vmovupd	%ymm13, (%rbx,%r8,8)
addq	$4, %r8
vpaddq	%ymm10, %ymm12, %ymm12
cmpq	$1300, %r8
jne	LBB0_5
