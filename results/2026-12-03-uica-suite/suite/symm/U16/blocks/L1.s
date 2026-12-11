vpaddq	%ymm0, %ymm1, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm7, %xmm17, %xmm20
vpsrlq	$32, %xmm17, %xmm18
vpmuludq	%xmm7, %xmm18, %xmm19
vpaddq	32(%rsp), %ymm1, %ymm18
vpmovqd	%ymm18, %xmm18
vpmuludq	%xmm7, %xmm18, %xmm21
vpermt2d	%xmm19, %xmm8, %xmm20
vpsrlq	$32, %xmm18, %xmm19
vpmuludq	%xmm7, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm8, %xmm21
vpaddq	96(%rsp), %ymm1, %ymm19
vpmovqd	%ymm19, %xmm19
vpsrld	$5, %xmm20, %xmm22
vpmuludq	%xmm7, %xmm19, %xmm23
vpsrlq	$32, %xmm19, %xmm20
vpmuludq	%xmm7, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm8, %xmm23
vpaddq	160(%rsp), %ymm1, %ymm20
vpsrld	$5, %xmm21, %xmm24
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm7, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm25
vpmuludq	%xmm7, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm8, %xmm21
vpsrld	$5, %xmm23, %xmm26
vpsrld	$5, %xmm21, %xmm27
vpaddq	128(%rsp), %ymm1, %ymm21
vpmovqd	%ymm21, %xmm21
vpmuludq	%xmm7, %xmm21, %xmm23
vpmulld	%xmm6, %xmm22, %xmm25
vpsrlq	$32, %xmm21, %xmm22
vpmuludq	%xmm7, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm8, %xmm23
vpsrld	$5, %xmm23, %xmm28
vpmulld	%xmm6, %xmm24, %xmm23
vpaddq	192(%rsp), %ymm1, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm7, %xmm22, %xmm24
vpsrlq	$32, %xmm22, %xmm29
vpmulld	%xmm6, %xmm26, %xmm26
vpmuludq	%xmm7, %xmm29, %xmm29
vpermt2d	%xmm29, %xmm8, %xmm24
vpsrld	$5, %xmm24, %xmm29
vpaddq	320(%rsp), %ymm1, %ymm24
vpmulld	%xmm6, %xmm27, %xmm30
vpmovqd	%ymm24, %xmm24
vpmuludq	%xmm7, %xmm24, %xmm27
vpsrlq	$32, %xmm24, %xmm31
vpmuludq	%xmm7, %xmm31, %xmm31
vpmulld	%xmm6, %xmm28, %xmm28
vpermt2d	%xmm31, %xmm8, %xmm27
vpsrld	$5, %xmm27, %xmm31
vpaddq	288(%rsp), %ymm1, %ymm27
vpmovqd	%ymm27, %xmm27
vpmulld	%xmm6, %xmm29, %xmm29
vpmuludq	%xmm7, %xmm27, %xmm2
vpsrlq	$32, %xmm27, %xmm3
vpmuludq	%xmm7, %xmm3, %xmm3
vpermt2d	%xmm3, %xmm8, %xmm2
vpmulld	%xmm6, %xmm31, %xmm3
vpsrld	$5, %xmm2, %xmm2
vpaddq	256(%rsp), %ymm1, %ymm31
vpmovqd	%ymm31, %xmm31
vpmuludq	%xmm7, %xmm31, %xmm4
vpmulld	%xmm6, %xmm2, %xmm2
vpsrlq	$32, %xmm31, %xmm5
vpmuludq	%xmm7, %xmm5, %xmm5
vpermt2d	%xmm5, %xmm8, %xmm4
vpsrld	$5, %xmm4, %xmm4
vpmulld	%xmm6, %xmm4, %xmm4
vpsubd	%xmm25, %xmm17, %xmm17
vpaddq	%ymm1, %ymm10, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm7, %xmm5, %xmm25
vpsrlq	$32, %xmm5, %xmm6
vpsubd	%xmm23, %xmm18, %xmm18
vpmuludq	%xmm7, %xmm6, %xmm6
vpermt2d	%xmm6, %xmm8, %xmm25
vpsrld	$5, %xmm25, %xmm6
vpmulld	LCPI0_18(%rip){1to4}, %xmm6, %xmm6
vpsubd	%xmm26, %xmm19, %xmm23
vpsubd	%xmm30, %xmm20, %xmm19
vpaddq	%ymm11, %ymm1, %ymm20
vpmovqd	%ymm20, %xmm30
vpmuludq	%xmm7, %xmm30, %xmm25
vpsrlq	$32, %xmm30, %xmm26
vpsubd	%xmm28, %xmm21, %xmm20
vpmuludq	%xmm7, %xmm26, %xmm21
vpermt2d	%xmm21, %xmm8, %xmm25
vpsrld	$5, %xmm25, %xmm21
vpmulld	LCPI0_18(%rip){1to4}, %xmm21, %xmm28
vpsubd	%xmm29, %xmm22, %xmm22
vpsubd	%xmm3, %xmm24, %xmm21
vpaddq	%ymm1, %ymm12, %ymm3
vpmovqd	%ymm3, %xmm3
vpmuludq	%xmm7, %xmm3, %xmm24
vpsrlq	$32, %xmm3, %xmm26
vpsubd	%xmm2, %xmm27, %xmm25
vpmuludq	%xmm7, %xmm26, %xmm2
vpermt2d	%xmm2, %xmm8, %xmm24
vpsrld	$5, %xmm24, %xmm2
vpmulld	LCPI0_18(%rip){1to4}, %xmm2, %xmm2
vpsubd	%xmm4, %xmm31, %xmm4
vpsubd	%xmm6, %xmm5, %xmm26
vpaddq	%ymm1, %ymm13, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm7, %xmm5, %xmm6
vpsrlq	$32, %xmm5, %xmm24
vpsubd	%xmm28, %xmm30, %xmm28
vpmuludq	%xmm7, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm8, %xmm6
vpsrld	$5, %xmm6, %xmm6
vpmulld	LCPI0_18(%rip){1to4}, %xmm6, %xmm6
vpsubd	%xmm2, %xmm3, %xmm24
vpaddq	%ymm1, %ymm14, %ymm2
vpmovqd	%ymm2, %xmm2
vpmuludq	%xmm7, %xmm2, %xmm3
vpsrlq	$32, %xmm2, %xmm27
vpmuludq	%xmm7, %xmm27, %xmm29
vpsubd	%xmm6, %xmm5, %xmm27
vpermt2d	%xmm29, %xmm8, %xmm3
vpsrld	$5, %xmm3, %xmm3
vpmulld	LCPI0_18(%rip){1to4}, %xmm3, %xmm3
vpaddq	%ymm1, %ymm15, %ymm5
vpsubd	%xmm3, %xmm2, %xmm2
vpmovqd	%ymm5, %xmm3
vpmuludq	%xmm7, %xmm3, %xmm5
vpsrlq	$32, %xmm3, %xmm6
vpmuludq	%xmm7, %xmm6, %xmm6
vcvtdq2pd	%xmm17, %ymm17
vpermt2d	%xmm6, %xmm8, %xmm5
vdivpd	%ymm9, %ymm17, %ymm6
vcvtdq2pd	%xmm18, %ymm17
vmovupd	%ymm6, -480(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm17, %ymm6
vcvtdq2pd	%xmm23, %ymm17
vdivpd	%ymm9, %ymm17, %ymm17
vmovupd	%ymm6, -448(%rbx,%rsi,8)
vcvtdq2pd	%xmm19, %ymm6
vcvtdq2pd	%xmm20, %ymm18
vmovupd	%ymm17, -416(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm6, %ymm6
vdivpd	%ymm9, %ymm18, %ymm17
vcvtdq2pd	%xmm22, %ymm18
vmovupd	%ymm6, -384(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm18, %ymm6
vcvtdq2pd	%xmm21, %ymm18
vdivpd	%ymm9, %ymm18, %ymm18
vmovupd	%ymm17, -352(%rbx,%rsi,8)
vcvtdq2pd	%xmm25, %ymm17
vcvtdq2pd	%xmm4, %ymm4
vmovupd	%ymm6, -320(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm17, %ymm6
vdivpd	%ymm9, %ymm4, %ymm4
vcvtdq2pd	%xmm26, %ymm17
vmovupd	%ymm18, -288(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm17, %ymm17
vcvtdq2pd	%xmm28, %ymm18
vpsrld	$5, %xmm5, %xmm5
vmovupd	%ymm6, -256(%rbx,%rsi,8)
vpmulld	LCPI0_18(%rip){1to4}, %xmm5, %xmm5
vpsubd	%xmm5, %xmm3, %xmm3
vpaddq	%ymm16, %ymm1, %ymm5
vmovupd	%ymm4, -224(%rbx,%rsi,8)
vpmovqd	%ymm5, %xmm4
vpmuludq	%xmm7, %xmm4, %xmm5
vpsrlq	$32, %xmm4, %xmm6
vpmuludq	%xmm7, %xmm6, %xmm6
vmovupd	%ymm17, -192(%rbx,%rsi,8)
vpermt2d	%xmm6, %xmm8, %xmm5
vdivpd	%ymm9, %ymm18, %ymm6
vcvtdq2pd	%xmm24, %ymm17
vmovupd	%ymm6, -160(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm17, %ymm6
vcvtdq2pd	%xmm27, %ymm17
vdivpd	%ymm9, %ymm17, %ymm17
vmovupd	%ymm6, -128(%rbx,%rsi,8)
vpbroadcastd	LCPI0_18(%rip), %xmm6
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vmovupd	%ymm17, -96(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm2, %ymm2
vpsrld	$5, %xmm5, %xmm5
vpmulld	%xmm6, %xmm5, %xmm5
vmovupd	%ymm2, -64(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm3, %ymm2
vpsubd	%xmm5, %xmm4, %xmm3
vcvtdq2pd	%xmm3, %ymm3
vmovupd	%ymm2, -32(%rbx,%rsi,8)
vdivpd	%ymm9, %ymm3, %ymm2
vmovupd	%ymm2, (%rbx,%rsi,8)
addq	$64, %rsi
vpaddq	LCPI0_35(%rip){1to4}, %ymm1, %ymm1
addq	$-16, %rdx
jne	LBB0_15
