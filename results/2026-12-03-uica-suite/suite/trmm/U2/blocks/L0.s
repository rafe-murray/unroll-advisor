vpaddq	%ymm12, %ymm13, %ymm15
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm8, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm8, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm16
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm9, %xmm16, %xmm16
vpaddq	%ymm14, %ymm13, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm8, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm8, %xmm19, %xmm19
vpsubd	%xmm16, %xmm15, %xmm15
vpermt2d	%xmm19, %xmm2, %xmm18
vpsrld	$6, %xmm18, %xmm16
vpmulld	%xmm9, %xmm16, %xmm16
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm10, %ymm15, %ymm15
vpsubd	%xmm16, %xmm17, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vmovupd	%ymm15, -32(%r12,%r11,8)
vdivpd	%ymm10, %ymm16, %ymm15
vmovupd	%ymm15, (%r12,%r11,8)
addq	$8, %r11
vpaddq	%ymm6, %ymm13, %ymm13
addq	$-2, %r14
jne	LBB0_7
