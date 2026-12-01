vpaddq	%ymm13, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm7, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm7, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm8, %xmm23
vpandd	%xmm9, %xmm23, %xmm24
vpsrld	$7, %xmm23, %xmm23
vpaddq	%ymm14, %ymm21, %ymm25
vpmovqd	%ymm25, %xmm25
vpslld	$5, %xmm23, %xmm23
vpmuludq	%xmm7, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm7, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm8, %xmm26
vpandd	%xmm9, %xmm26, %xmm27
vpaddd	%xmm23, %xmm24, %xmm23
vpsrld	$7, %xmm26, %xmm24
vpslld	$5, %xmm24, %xmm24
vpaddd	%xmm24, %xmm27, %xmm24
vpaddq	%ymm15, %ymm21, %ymm26
vpmovqd	%ymm26, %xmm26
vpsubd	%xmm23, %xmm22, %xmm22
vpmuludq	%xmm7, %xmm26, %xmm23
vpsrlq	$32, %xmm26, %xmm27
vpmuludq	%xmm7, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm8, %xmm23
vpandd	%xmm9, %xmm23, %xmm27
vpsubd	%xmm24, %xmm25, %xmm24
vpsrld	$7, %xmm23, %xmm23
vpslld	$5, %xmm23, %xmm23
vpaddd	%xmm23, %xmm27, %xmm23
vpsubd	%xmm23, %xmm26, %xmm23
vcvtdq2pd	%xmm22, %ymm22
vpaddq	%ymm16, %ymm21, %ymm25
vpmovqd	%ymm25, %xmm25
vpmuludq	%xmm7, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vcvtdq2pd	%xmm24, %ymm24
vpmuludq	%xmm7, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm8, %xmm26
vpandd	%xmm9, %xmm26, %xmm27
vpsrld	$7, %xmm26, %xmm26
vcvtdq2pd	%xmm23, %ymm23
vpslld	$5, %xmm26, %xmm26
vpaddd	%xmm26, %xmm27, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vpaddq	%ymm17, %ymm21, %ymm26
vcvtdq2pd	%xmm25, %ymm25
vpmovqd	%ymm26, %xmm26
vpmuludq	%xmm7, %xmm26, %xmm27
vpsrlq	$32, %xmm26, %xmm28
vpmuludq	%xmm7, %xmm28, %xmm28
vpermt2d	%xmm28, %xmm8, %xmm27
vdivpd	%ymm10, %ymm22, %ymm22
vpandd	%xmm9, %xmm27, %xmm28
vpsrld	$7, %xmm27, %xmm27
vpslld	$5, %xmm27, %xmm27
vpaddd	%xmm27, %xmm28, %xmm27
vpsubd	%xmm27, %xmm26, %xmm26
vdivpd	%ymm10, %ymm24, %ymm24
vcvtdq2pd	%xmm26, %ymm26
vpaddq	%ymm18, %ymm21, %ymm27
vpmovqd	%ymm27, %xmm27
vpmuludq	%xmm7, %xmm27, %xmm28
vdivpd	%ymm10, %ymm23, %ymm23
vpsrlq	$32, %xmm27, %xmm29
vpmuludq	%xmm7, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm8, %xmm28
vpandd	%xmm9, %xmm28, %xmm29
vpsrld	$7, %xmm28, %xmm28
vdivpd	%ymm10, %ymm25, %ymm25
vpslld	$5, %xmm28, %xmm28
vpaddd	%xmm28, %xmm29, %xmm28
vpsubd	%xmm28, %xmm27, %xmm27
vcvtdq2pd	%xmm27, %ymm27
vdivpd	%ymm10, %ymm26, %ymm26
vpaddq	%ymm19, %ymm21, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm7, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vmovupd	%ymm22, -224(%rdx,%rdi,8)
vpmuludq	%xmm7, %xmm30, %xmm22
vpermt2d	%xmm22, %xmm8, %xmm29
vpandd	%xmm9, %xmm29, %xmm22
vpsrld	$7, %xmm29, %xmm29
vmovupd	%ymm24, -192(%rdx,%rdi,8)
vpslld	$5, %xmm29, %xmm24
vpaddd	%xmm24, %xmm22, %xmm22
vpsubd	%xmm22, %xmm28, %xmm22
vpaddq	%ymm20, %ymm21, %ymm24
vmovupd	%ymm23, -160(%rdx,%rdi,8)
vpmovqd	%ymm24, %xmm23
vpmuludq	%xmm7, %xmm23, %xmm24
vpsrlq	$32, %xmm23, %xmm28
vpmuludq	%xmm7, %xmm28, %xmm28
vmovupd	%ymm25, -128(%rdx,%rdi,8)
vpermt2d	%xmm28, %xmm8, %xmm24
vpandd	%xmm9, %xmm24, %xmm25
vpsrld	$7, %xmm24, %xmm24
vpslld	$5, %xmm24, %xmm24
vmovupd	%ymm26, -96(%rdx,%rdi,8)
vpaddd	%xmm24, %xmm25, %xmm24
vdivpd	%ymm10, %ymm27, %ymm25
vcvtdq2pd	%xmm22, %ymm22
vmovupd	%ymm25, -64(%rdx,%rdi,8)
vdivpd	%ymm10, %ymm22, %ymm22
vpsubd	%xmm24, %xmm23, %xmm23
vcvtdq2pd	%xmm23, %ymm23
vmovupd	%ymm22, -32(%rdx,%rdi,8)
vdivpd	%ymm10, %ymm23, %ymm22
vmovupd	%ymm22, (%rdx,%rdi,8)
addq	$32, %rdi
vpaddq	%ymm11, %ymm21, %ymm21
cmpq	$160, %rdi
jne	LBB1_3
