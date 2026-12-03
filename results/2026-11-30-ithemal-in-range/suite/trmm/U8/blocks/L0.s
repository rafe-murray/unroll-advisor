vpaddq	%ymm24, %ymm25, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm2, %xmm20
vpaddq	64(%rsp), %ymm25, %ymm21
vpmovqd	%ymm21, %xmm21
vpsrld	$6, %xmm20, %xmm20
vpmuludq	%xmm14, %xmm21, %xmm22
vpsrlq	$32, %xmm21, %xmm23
vpmuludq	%xmm14, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm2, %xmm22
vpmulld	%xmm15, %xmm20, %xmm20
vpsrld	$6, %xmm22, %xmm22
vpaddq	%ymm27, %ymm25, %ymm23
vpmovqd	%ymm23, %xmm23
vpmuludq	%xmm14, %xmm23, %xmm0
vpmulld	%xmm15, %xmm22, %xmm22
vpsrlq	$32, %xmm23, %xmm17
vpmuludq	%xmm14, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm0
vpsrld	$6, %xmm0, %xmm0
vpmulld	%xmm15, %xmm0, %xmm0
vpsubd	%xmm20, %xmm19, %xmm17
vpaddq	%ymm28, %ymm25, %ymm19
vpmovqd	%ymm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm13
vpsubd	%xmm22, %xmm21, %xmm21
vpmuludq	%xmm14, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm2, %xmm20
vpsrld	$6, %xmm20, %xmm13
vpmulld	%xmm15, %xmm13, %xmm13
vpsubd	%xmm0, %xmm23, %xmm0
vpaddq	%ymm29, %ymm25, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm14, %xmm20, %xmm22
vpsrlq	$32, %xmm20, %xmm23
vpmuludq	%xmm14, %xmm23, %xmm23
vpsubd	%xmm13, %xmm19, %xmm13
vpermt2d	%xmm23, %xmm2, %xmm22
vpsrld	$6, %xmm22, %xmm19
vpmulld	%xmm15, %xmm19, %xmm19
vcvtdq2pd	%xmm17, %ymm17
vpsubd	%xmm19, %xmm20, %xmm19
vpaddq	%ymm30, %ymm25, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm14, %xmm20, %xmm22
vcvtdq2pd	%xmm21, %ymm21
vpsrlq	$32, %xmm20, %xmm23
vpmuludq	%xmm14, %xmm23, %xmm23
vpermt2d	%xmm23, %xmm2, %xmm22
vpsrld	$6, %xmm22, %xmm22
vcvtdq2pd	%xmm0, %ymm0
vpmulld	%xmm15, %xmm22, %xmm22
vpsubd	%xmm22, %xmm20, %xmm20
vpaddq	%ymm31, %ymm25, %ymm22
vpmovqd	%ymm22, %xmm22
vdivpd	%ymm16, %ymm17, %ymm17
vpmuludq	%xmm14, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm26
vpmuludq	%xmm14, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm2, %xmm23
vpsrld	$6, %xmm23, %xmm23
vdivpd	%ymm16, %ymm21, %ymm21
vpmulld	%xmm15, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vpaddq	%ymm18, %ymm25, %ymm23
vmovupd	%ymm17, -224(%r8,%r14,8)
vpmovqd	%ymm23, %xmm17
vpmuludq	%xmm14, %xmm17, %xmm23
vpsrlq	$32, %xmm17, %xmm26
vpmuludq	%xmm14, %xmm26, %xmm26
vmovupd	%ymm21, -192(%r8,%r14,8)
vpermt2d	%xmm26, %xmm2, %xmm23
vdivpd	%ymm16, %ymm0, %ymm0
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm0, -160(%r8,%r14,8)
vdivpd	%ymm16, %ymm13, %ymm0
vcvtdq2pd	%xmm19, %ymm13
vdivpd	%ymm16, %ymm13, %ymm13
vmovupd	%ymm0, -128(%r8,%r14,8)
vcvtdq2pd	%xmm20, %ymm0
vcvtdq2pd	%xmm22, %ymm19
vmovupd	%ymm13, -96(%r8,%r14,8)
vdivpd	%ymm16, %ymm0, %ymm0
vpsrld	$6, %xmm23, %xmm13
vpmulld	%xmm15, %xmm13, %xmm13
vmovupd	%ymm0, -64(%r8,%r14,8)
vdivpd	%ymm16, %ymm19, %ymm0
vpsubd	%xmm13, %xmm17, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm0, -32(%r8,%r14,8)
vdivpd	%ymm16, %ymm13, %ymm0
vmovupd	%ymm0, (%r8,%r14,8)
addq	$32, %r14
vpaddq	%ymm12, %ymm25, %ymm25
addq	$-8, %r13
jne	LBB0_7
