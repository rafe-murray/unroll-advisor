vpmullq	%ymm8, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm3, %xmm10, %xmm10
vpmuludq	%xmm4, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$8, %xmm11, %xmm11
vpaddq	%ymm7, %ymm9, %ymm12
vpmullq	%ymm8, %ymm12, %ymm12
vpmulld	%xmm5, %xmm11, %xmm11
vpmovqd	%ymm12, %xmm12
vpsubd	%xmm3, %xmm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpsubd	%xmm11, %xmm10, %xmm10
vpermt2d	%xmm14, %xmm0, %xmm13
vpsrld	$8, %xmm13, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vpsubd	%xmm11, %xmm12, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm10, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm11, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm9, %ymm9
cmpq	$1000, %rdx
jne	LBB0_2
