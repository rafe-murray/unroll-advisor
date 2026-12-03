vpaddq	%ymm0, %ymm1, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm24, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm24, %xmm7, %xmm7
vpermt2d	%xmm7, %xmm25, %xmm6
vpaddq	%ymm2, %ymm1, %ymm7
vpmovqd	%ymm7, %xmm7
vpsrld	$5, %xmm6, %xmm6
vpmuludq	%xmm24, %xmm7, %xmm8
vpsrlq	$32, %xmm7, %xmm9
vpmuludq	%xmm24, %xmm9, %xmm9
vpermt2d	%xmm9, %xmm25, %xmm8
vpmulld	%xmm26, %xmm6, %xmm6
vpsrld	$5, %xmm8, %xmm8
vpmulld	%xmm26, %xmm8, %xmm8
vpaddq	%ymm3, %ymm1, %ymm9
vpmovqd	%ymm9, %xmm9
vpsubd	%xmm6, %xmm5, %xmm5
vpmuludq	%xmm24, %xmm9, %xmm6
vpsrlq	$32, %xmm9, %xmm10
vpmuludq	%xmm24, %xmm10, %xmm10
vpermt2d	%xmm10, %xmm25, %xmm6
vpsrld	$5, %xmm6, %xmm6
vpsubd	%xmm8, %xmm7, %xmm7
vpmulld	%xmm26, %xmm6, %xmm6
vpaddq	%ymm4, %ymm1, %ymm8
vpmovqd	%ymm8, %xmm8
vpmuludq	%xmm24, %xmm8, %xmm10
vpsubd	%xmm6, %xmm9, %xmm6
vpsrlq	$32, %xmm8, %xmm9
vpmuludq	%xmm24, %xmm9, %xmm9
vpermt2d	%xmm9, %xmm25, %xmm10
vcvtdq2pd	%xmm5, %ymm5
vdivpd	%ymm27, %ymm5, %ymm5
vcvtdq2pd	%xmm7, %ymm7
vcvtdq2pd	%xmm6, %ymm6
vmovupd	%ymm5, -96(%r13,%rdx,8)
vdivpd	%ymm27, %ymm7, %ymm5
vpsrld	$5, %xmm10, %xmm7
vpmulld	%xmm26, %xmm7, %xmm7
vmovupd	%ymm5, -64(%r13,%rdx,8)
vdivpd	%ymm27, %ymm6, %ymm5
vpsubd	%xmm7, %xmm8, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vmovupd	%ymm5, -32(%r13,%rdx,8)
vdivpd	%ymm27, %ymm6, %ymm5
vmovupd	%ymm5, (%r13,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm28, %ymm1, %ymm1
addq	$-4, %rsi
jne	LBB0_14
