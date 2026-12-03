vpmullq	%ymm8, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpaddd	%xmm4, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpaddq	%ymm17, %ymm9, %ymm13
vpmullq	%ymm8, %ymm13, %ymm13
vpmuludq	%xmm5, %xmm12, %xmm12
vpmovqd	%ymm13, %xmm13
vpaddd	%xmm4, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm12, %xmm0, %xmm11
vpaddq	%ymm1, %ymm9, %ymm12
vpmullq	%ymm8, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpermt2d	%xmm15, %xmm0, %xmm14
vpaddd	%xmm4, %xmm12, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm15
vpsrlq	$32, %xmm12, %xmm16
vpmuludq	%xmm5, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsrld	$6, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm11, %xmm10, %xmm10
vpsrld	$6, %xmm15, %xmm11
vpaddq	%ymm2, %ymm9, %ymm15
vpmullq	%ymm8, %ymm15, %ymm15
vpsubd	%xmm14, %xmm13, %xmm13
vpmulld	%xmm6, %xmm11, %xmm11
vpmovqd	%ymm15, %xmm14
vpaddd	%xmm4, %xmm14, %xmm14
vpmuludq	%xmm5, %xmm14, %xmm15
vpsubd	%xmm11, %xmm12, %xmm11
vpsrlq	$32, %xmm14, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm15
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vcvtdq2pd	%xmm13, %ymm12
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm10, -96(%rax,%rdx,8)
vdivpd	%ymm7, %ymm12, %ymm10
vpsrld	$6, %xmm15, %xmm12
vpmulld	%xmm6, %xmm12, %xmm12
vmovupd	%ymm10, -64(%rax,%rdx,8)
vdivpd	%ymm7, %ymm11, %ymm10
vpsubd	%xmm12, %xmm14, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm10, -32(%rax,%rdx,8)
vdivpd	%ymm7, %ymm11, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm18, %ymm9, %ymm9
cmpq	$1200, %rdx
jne	LBB0_7
