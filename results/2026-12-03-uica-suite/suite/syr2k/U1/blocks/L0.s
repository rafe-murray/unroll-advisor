vpmullq	%ymm11, %ymm12, %ymm13
vpmovqd	%ymm13, %xmm13
vpsubd	%xmm10, %xmm13, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpaddd	%xmm7, %xmm13, %xmm13
vpmuludq	%xmm8, %xmm13, %xmm16
vpsrlq	$32, %xmm13, %xmm17
vpmuludq	%xmm8, %xmm17, %xmm17
vpsubd	%xmm15, %xmm14, %xmm14
vpermt2d	%xmm17, %xmm1, %xmm16
vpsrld	$6, %xmm16, %xmm15
vpmulld	%xmm9, %xmm15, %xmm15
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm6, %ymm14, %ymm14
vpsubd	%xmm15, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm14, (%r8,%rsi,8)
vdivpd	%ymm3, %ymm13, %ymm13
vmovupd	%ymm13, (%r9,%rsi,8)
addq	$4, %rsi
vpaddq	%ymm18, %ymm12, %ymm12
cmpq	$1000, %rsi
jne	LBB0_5
