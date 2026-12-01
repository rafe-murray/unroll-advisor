vpaddq	%ymm3, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vpmovqd	%ymm11, %xmm11
vpsubd	%xmm4, %xmm11, %xmm11
vpmuludq	%xmm5, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm12
vpsrld	$7, %xmm12, %xmm12
vpaddq	%ymm8, %ymm10, %ymm13
vpmullq	%ymm9, %ymm13, %ymm13
vpmulld	%xmm6, %xmm12, %xmm12
vpmovqd	%ymm13, %xmm13
vpsubd	%xmm4, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpsubd	%xmm12, %xmm11, %xmm11
vpermt2d	%xmm15, %xmm0, %xmm14
vpsrld	$7, %xmm14, %xmm12
vpmulld	%xmm6, %xmm12, %xmm12
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm7, %ymm11, %ymm11
vpsubd	%xmm12, %xmm13, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vmovupd	%ymm11, -32(%rax,%rdx,8)
vdivpd	%ymm7, %ymm12, %ymm11
vmovupd	%ymm11, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm10, %ymm10
cmpq	$1200, %rdx
jne	LBB0_12
