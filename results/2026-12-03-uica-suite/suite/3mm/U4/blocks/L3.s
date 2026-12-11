vpaddq	%ymm4, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpaddd	%xmm2, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm14
vpsrld	$6, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vmovupd	%ymm13, -96(%rsi,%rdx,8)
vpaddq	%ymm8, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpaddd	%xmm2, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm14
vpsrld	$6, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vpaddq	%ymm9, %ymm12, %ymm14
vpmullq	%ymm11, %ymm14, %ymm14
vmovupd	%ymm13, -64(%rsi,%rdx,8)
vpmovqd	%ymm14, %xmm13
vpaddd	%xmm2, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm14
vpsrld	$6, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vmovupd	%ymm13, -32(%rsi,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_18
vpaddq	%ymm10, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpaddd	%xmm2, %xmm13, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm5, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm0, %xmm14
vpsrld	$6, %xmm14, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vmovupd	%ymm13, (%rsi,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm12, %ymm12
jmp	LBB0_16
