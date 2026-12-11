vpaddq	%ymm16, %ymm17, %ymm21
vpmovqd	%ymm21, %xmm21
vpmuludq	%xmm10, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm10, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm2, %xmm22
vpaddq	%ymm18, %ymm17, %ymm23
vpmovqd	%ymm23, %xmm23
vpsrld	$6, %xmm22, %xmm22
vpmuludq	%xmm10, %xmm23, %xmm24
vpsrlq	$32, %xmm23, %xmm25
vpmuludq	%xmm10, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm2, %xmm24
vpmulld	%xmm11, %xmm22, %xmm22
vpsrld	$6, %xmm24, %xmm24
vpmulld	%xmm11, %xmm24, %xmm24
vpaddq	%ymm19, %ymm17, %ymm25
vpmovqd	%ymm25, %xmm25
vpsubd	%xmm22, %xmm21, %xmm21
vpmuludq	%xmm10, %xmm25, %xmm22
vpsrlq	$32, %xmm25, %xmm26
vpmuludq	%xmm10, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm2, %xmm22
vpsrld	$6, %xmm22, %xmm22
vpsubd	%xmm24, %xmm23, %xmm23
vpmulld	%xmm11, %xmm22, %xmm22
vpaddq	%ymm20, %ymm17, %ymm24
vpmovqd	%ymm24, %xmm24
vpmuludq	%xmm10, %xmm24, %xmm26
vpsubd	%xmm22, %xmm25, %xmm22
vpsrlq	$32, %xmm24, %xmm25
vpmuludq	%xmm10, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm2, %xmm26
vcvtdq2pd	%xmm21, %ymm21
vdivpd	%ymm12, %ymm21, %ymm21
vcvtdq2pd	%xmm23, %ymm23
vcvtdq2pd	%xmm22, %ymm22
vmovupd	%ymm21, -96(%r13,%r14,8)
vdivpd	%ymm12, %ymm23, %ymm21
vpsrld	$6, %xmm26, %xmm23
vpmulld	%xmm11, %xmm23, %xmm23
vmovupd	%ymm21, -64(%r13,%r14,8)
vdivpd	%ymm12, %ymm22, %ymm21
vpsubd	%xmm23, %xmm24, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vmovupd	%ymm21, -32(%r13,%r14,8)
vdivpd	%ymm12, %ymm22, %ymm21
vmovupd	%ymm21, (%r13,%r14,8)
addq	$16, %r14
vpaddq	%ymm8, %ymm17, %ymm17
addq	$-4, %r15
jne	LBB0_7
