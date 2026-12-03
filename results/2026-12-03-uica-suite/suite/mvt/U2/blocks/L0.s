vpmullq	%ymm9, %ymm10, %ymm11
vpmovqd	%ymm11, %xmm11
vpmuludq	%xmm3, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm4, %xmm12
vpsrld	$7, %xmm12, %xmm12
vpaddq	%ymm7, %ymm10, %ymm13
vpmullq	%ymm9, %ymm13, %ymm13
vpmulld	%xmm5, %xmm12, %xmm12
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpsubd	%xmm12, %xmm11, %xmm11
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$7, %xmm14, %xmm12
vpmulld	%xmm5, %xmm12, %xmm12
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm6, %ymm11, %ymm11
vpsubd	%xmm12, %xmm13, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vmovupd	%ymm11, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm12, %ymm11
vmovupd	%ymm11, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm8, %ymm10, %ymm10
cmpq	$2000, %rdx
jne	LBB0_2
