vpaddq	%ymm0, %ymm1, %ymm9
vpmovqd	%ymm9, %xmm9
vpmuludq	%xmm24, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm24, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm25, %xmm10
vpaddq	%ymm2, %ymm1, %ymm11
vpmovqd	%ymm11, %xmm11
vpsrld	$5, %xmm10, %xmm10
vpmuludq	%xmm24, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm24, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm25, %xmm12
vpmulld	%xmm26, %xmm10, %xmm10
vpsrld	$5, %xmm12, %xmm12
vpaddq	%ymm3, %ymm1, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm24, %xmm13, %xmm14
vpmulld	%xmm26, %xmm12, %xmm12
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm24, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm25, %xmm14
vpsrld	$5, %xmm14, %xmm14
vpmulld	%xmm26, %xmm14, %xmm14
vpsubd	%xmm10, %xmm9, %xmm9
vpaddq	%ymm4, %ymm1, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm24, %xmm10, %xmm15
vpsrlq	$32, %xmm10, %xmm16
vpsubd	%xmm12, %xmm11, %xmm11
vpmuludq	%xmm24, %xmm16, %xmm12
vpermt2d	%xmm12, %xmm25, %xmm15
vpsrld	$5, %xmm15, %xmm12
vpmulld	%xmm26, %xmm12, %xmm12
vpsubd	%xmm14, %xmm13, %xmm13
vpaddq	%ymm5, %ymm1, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm24, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm24, %xmm16, %xmm16
vpsubd	%xmm12, %xmm10, %xmm10
vpermt2d	%xmm16, %xmm25, %xmm15
vpsrld	$5, %xmm15, %xmm12
vpmulld	%xmm26, %xmm12, %xmm12
vcvtdq2pd	%xmm9, %ymm9
vpsubd	%xmm12, %xmm14, %xmm12
vpaddq	%ymm6, %ymm1, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm24, %xmm14, %xmm15
vcvtdq2pd	%xmm11, %ymm11
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm24, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm25, %xmm15
vpsrld	$5, %xmm15, %xmm15
vcvtdq2pd	%xmm13, %ymm13
vpmulld	%xmm26, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vpaddq	%ymm7, %ymm1, %ymm15
vpmovqd	%ymm15, %xmm15
vdivpd	%ymm27, %ymm9, %ymm9
vpmuludq	%xmm24, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm24, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm25, %xmm16
vpsrld	$5, %xmm16, %xmm16
vdivpd	%ymm27, %ymm11, %ymm11
vpmulld	%xmm26, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vpaddq	%ymm8, %ymm1, %ymm16
vmovupd	%ymm9, -224(%r13,%rdx,8)
vpmovqd	%ymm16, %xmm9
vpmuludq	%xmm24, %xmm9, %xmm16
vpsrlq	$32, %xmm9, %xmm17
vpmuludq	%xmm24, %xmm17, %xmm17
vmovupd	%ymm11, -192(%r13,%rdx,8)
vpermt2d	%xmm17, %xmm25, %xmm16
vdivpd	%ymm27, %ymm13, %ymm11
vcvtdq2pd	%xmm10, %ymm10
vmovupd	%ymm11, -160(%r13,%rdx,8)
vdivpd	%ymm27, %ymm10, %ymm10
vcvtdq2pd	%xmm12, %ymm11
vdivpd	%ymm27, %ymm11, %ymm11
vmovupd	%ymm10, -128(%r13,%rdx,8)
vcvtdq2pd	%xmm14, %ymm10
vcvtdq2pd	%xmm15, %ymm12
vmovupd	%ymm11, -96(%r13,%rdx,8)
vdivpd	%ymm27, %ymm10, %ymm10
vpsrld	$5, %xmm16, %xmm11
vpmulld	%xmm26, %xmm11, %xmm11
vmovupd	%ymm10, -64(%r13,%rdx,8)
vdivpd	%ymm27, %ymm12, %ymm10
vpsubd	%xmm11, %xmm9, %xmm9
vcvtdq2pd	%xmm9, %ymm9
vmovupd	%ymm10, -32(%r13,%rdx,8)
vdivpd	%ymm27, %ymm9, %ymm9
vmovupd	%ymm9, (%r13,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm28, %ymm1, %ymm1
addq	$-8, %rsi
jne	LBB0_15
