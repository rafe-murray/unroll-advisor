vpmullq	%ymm7, %ymm8, %ymm9
vpmovqd	%ymm9, %xmm9
vpaddd	%xmm6, %xmm9, %xmm9
vpmuludq	%xmm0, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm0, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm1, %xmm10
vpsrld	$7, %xmm10, %xmm10
vpaddq	%ymm4, %ymm8, %ymm11
vpmullq	%ymm7, %ymm11, %ymm11
vpmulld	%xmm2, %xmm10, %xmm10
vpmovqd	%ymm11, %xmm11
vpaddd	%xmm6, %xmm11, %xmm11
vpmuludq	%xmm0, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm0, %xmm13, %xmm13
vpsubd	%xmm10, %xmm9, %xmm9
vpermt2d	%xmm13, %xmm1, %xmm12
vpsrld	$7, %xmm12, %xmm10
vpmulld	%xmm2, %xmm10, %xmm10
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm3, %ymm9, %ymm9
vpsubd	%xmm10, %xmm11, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vmovupd	%ymm9, -32(%rax,%rdx,8)
vdivpd	%ymm3, %ymm10, %ymm9
vmovupd	%ymm9, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm22, %ymm8, %ymm8
cmpq	$1200, %rdx
jne	LBB0_9
