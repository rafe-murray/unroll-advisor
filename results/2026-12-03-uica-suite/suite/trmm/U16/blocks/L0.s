vpaddq	%ymm28, %ymm0, %ymm16
vpmovqd	%ymm16, %xmm31
vpmuludq	%xmm22, %xmm31, %xmm16
vpsrlq	$32, %xmm31, %xmm17
vpmuludq	%xmm22, %xmm17, %xmm17
vpaddq	32(%rsp), %ymm0, %ymm18
vpmovqd	%ymm18, %xmm26
vpmuludq	%xmm22, %xmm26, %xmm18
vpermt2d	%xmm17, %xmm2, %xmm16
vpsrlq	$32, %xmm26, %xmm17
vpmuludq	%xmm22, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm2, %xmm18
vpaddq	128(%rsp), %ymm0, %ymm17
vpmovqd	%ymm17, %xmm27
vpsrld	$6, %xmm16, %xmm16
vpmuludq	%xmm22, %xmm27, %xmm17
vpsrlq	$32, %xmm27, %xmm19
vpmuludq	%xmm22, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm2, %xmm17
vpaddq	96(%rsp), %ymm0, %ymm19
vpsrld	$6, %xmm18, %xmm18
vpmovqd	%ymm19, %xmm29
vpmuludq	%xmm22, %xmm29, %xmm19
vpsrlq	$32, %xmm29, %xmm21
vpmuludq	%xmm22, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm2, %xmm19
vpsrld	$6, %xmm17, %xmm5
vpsrld	$6, %xmm19, %xmm19
vpaddq	448(%rsp), %ymm0, %ymm17
vpmovqd	%ymm17, %xmm25
vpmuludq	%xmm22, %xmm25, %xmm21
vpmulld	%xmm23, %xmm16, %xmm17
vpsrlq	$32, %xmm25, %xmm16
vpmuludq	%xmm22, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm2, %xmm21
vpsrld	$6, %xmm21, %xmm6
vpmulld	%xmm23, %xmm18, %xmm30
vpaddq	416(%rsp), %ymm0, %ymm16
vpmovqd	%ymm16, %xmm21
vpmuludq	%xmm22, %xmm21, %xmm16
vpsrlq	$32, %xmm21, %xmm7
vpmulld	%xmm23, %xmm5, %xmm18
vpmuludq	%xmm22, %xmm7, %xmm5
vpermt2d	%xmm5, %xmm2, %xmm16
vpsrld	$6, %xmm16, %xmm5
vpaddq	384(%rsp), %ymm0, %ymm7
vpmulld	%xmm23, %xmm19, %xmm8
vpmovqd	%ymm7, %xmm16
vpmuludq	%xmm22, %xmm16, %xmm7
vpsrlq	$32, %xmm16, %xmm19
vpmuludq	%xmm22, %xmm19, %xmm19
vpmulld	%xmm23, %xmm6, %xmm6
vpermt2d	%xmm19, %xmm2, %xmm7
vpsrld	$6, %xmm7, %xmm7
vpaddq	352(%rsp), %ymm0, %ymm19
vpmovqd	%ymm19, %xmm19
vpmulld	%xmm23, %xmm5, %xmm5
vpmuludq	%xmm22, %xmm19, %xmm9
vpsrlq	$32, %xmm19, %xmm10
vpmuludq	%xmm22, %xmm10, %xmm10
vpermt2d	%xmm10, %xmm2, %xmm9
vpmulld	%xmm23, %xmm7, %xmm7
vpsrld	$6, %xmm9, %xmm9
vpaddq	320(%rsp), %ymm0, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm22, %xmm10, %xmm11
vpmulld	%xmm23, %xmm9, %xmm9
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm22, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm2, %xmm11
vpsrld	$6, %xmm11, %xmm11
vpmulld	%xmm23, %xmm11, %xmm11
vpsubd	%xmm17, %xmm31, %xmm31
vpaddq	288(%rsp), %ymm0, %ymm12
vpmovqd	%ymm12, %xmm12
vpmuludq	%xmm22, %xmm12, %xmm17
vpsrlq	$32, %xmm12, %xmm13
vpsubd	%xmm30, %xmm26, %xmm26
vpmuludq	%xmm22, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm2, %xmm17
vpsrld	$6, %xmm17, %xmm13
vpmulld	%xmm23, %xmm13, %xmm13
vpsubd	%xmm18, %xmm27, %xmm30
vpsubd	%xmm8, %xmm29, %xmm27
vpaddq	256(%rsp), %ymm0, %ymm8
vpmovqd	%ymm8, %xmm8
vpmuludq	%xmm22, %xmm8, %xmm17
vpsrlq	$32, %xmm8, %xmm18
vpsubd	%xmm6, %xmm25, %xmm25
vpmuludq	%xmm22, %xmm18, %xmm6
vpermt2d	%xmm6, %xmm2, %xmm17
vpsrld	$6, %xmm17, %xmm6
vpmulld	%xmm23, %xmm6, %xmm6
vpsubd	%xmm5, %xmm21, %xmm29
vpsubd	%xmm7, %xmm16, %xmm21
vpaddq	224(%rsp), %ymm0, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm22, %xmm5, %xmm7
vpsrlq	$32, %xmm5, %xmm16
vpsubd	%xmm9, %xmm19, %xmm17
vpmuludq	%xmm22, %xmm16, %xmm9
vpermt2d	%xmm9, %xmm2, %xmm7
vpsrld	$6, %xmm7, %xmm7
vpmulld	%xmm23, %xmm7, %xmm7
vpsubd	%xmm11, %xmm10, %xmm9
vpsubd	%xmm13, %xmm12, %xmm18
vpaddq	192(%rsp), %ymm0, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm22, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpsubd	%xmm6, %xmm8, %xmm6
vpmuludq	%xmm22, %xmm12, %xmm8
vpermt2d	%xmm8, %xmm2, %xmm11
vpsrld	$6, %xmm11, %xmm8
vpmulld	%xmm23, %xmm8, %xmm8
vpsubd	%xmm7, %xmm5, %xmm16
vpaddq	160(%rsp), %ymm0, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm22, %xmm5, %xmm7
vpsrlq	$32, %xmm5, %xmm11
vpmuludq	%xmm22, %xmm11, %xmm11
vpsubd	%xmm8, %xmm10, %xmm19
vpermt2d	%xmm11, %xmm2, %xmm7
vpsrld	$6, %xmm7, %xmm7
vpmulld	%xmm23, %xmm7, %xmm7
vpaddq	512(%rsp), %ymm0, %ymm8
vpsubd	%xmm7, %xmm5, %xmm5
vpmovqd	%ymm8, %xmm7
vpmuludq	%xmm22, %xmm7, %xmm8
vpsrlq	$32, %xmm7, %xmm10
vpmuludq	%xmm22, %xmm10, %xmm10
vcvtdq2pd	%xmm31, %ymm11
vpermt2d	%xmm10, %xmm2, %xmm8
vdivpd	%ymm24, %ymm11, %ymm10
vcvtdq2pd	%xmm26, %ymm11
vmovupd	%ymm10, -480(%r8,%r13,8)
vdivpd	%ymm24, %ymm11, %ymm10
vcvtdq2pd	%xmm30, %ymm11
vdivpd	%ymm24, %ymm11, %ymm11
vmovupd	%ymm10, -448(%r8,%r13,8)
vcvtdq2pd	%xmm27, %ymm10
vcvtdq2pd	%xmm25, %ymm12
vmovupd	%ymm11, -416(%r8,%r13,8)
vdivpd	%ymm24, %ymm10, %ymm10
vdivpd	%ymm24, %ymm12, %ymm11
vcvtdq2pd	%xmm29, %ymm12
vmovupd	%ymm10, -384(%r8,%r13,8)
vdivpd	%ymm24, %ymm12, %ymm10
vcvtdq2pd	%xmm21, %ymm12
vdivpd	%ymm24, %ymm12, %ymm12
vmovupd	%ymm11, -352(%r8,%r13,8)
vcvtdq2pd	%xmm17, %ymm11
vcvtdq2pd	%xmm9, %ymm9
vmovupd	%ymm10, -320(%r8,%r13,8)
vdivpd	%ymm24, %ymm11, %ymm10
vdivpd	%ymm24, %ymm9, %ymm9
vcvtdq2pd	%xmm18, %ymm11
vmovupd	%ymm12, -288(%r8,%r13,8)
vdivpd	%ymm24, %ymm11, %ymm11
vcvtdq2pd	%xmm6, %ymm6
vpsrld	$6, %xmm8, %xmm8
vmovupd	%ymm10, -256(%r8,%r13,8)
vpmulld	%xmm23, %xmm8, %xmm8
vpsubd	%xmm8, %xmm7, %xmm7
vpaddq	480(%rsp), %ymm0, %ymm8
vmovupd	%ymm9, -224(%r8,%r13,8)
vpmovqd	%ymm8, %xmm8
vpmuludq	%xmm22, %xmm8, %xmm9
vpsrlq	$32, %xmm8, %xmm10
vpmuludq	%xmm22, %xmm10, %xmm10
vmovupd	%ymm11, -192(%r8,%r13,8)
vpermt2d	%xmm10, %xmm2, %xmm9
vdivpd	%ymm24, %ymm6, %ymm6
vcvtdq2pd	%xmm16, %ymm10
vmovupd	%ymm6, -160(%r8,%r13,8)
vdivpd	%ymm24, %ymm10, %ymm6
vcvtdq2pd	%xmm19, %ymm10
vdivpd	%ymm24, %ymm10, %ymm10
vmovupd	%ymm6, -128(%r8,%r13,8)
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm7, %ymm6
vmovupd	%ymm10, -96(%r8,%r13,8)
vdivpd	%ymm24, %ymm5, %ymm5
vpsrld	$6, %xmm9, %xmm7
vpmulld	%xmm23, %xmm7, %xmm7
vmovupd	%ymm5, -64(%r8,%r13,8)
vdivpd	%ymm24, %ymm6, %ymm5
vpsubd	%xmm7, %xmm8, %xmm6
vcvtdq2pd	%xmm6, %ymm6
vmovupd	%ymm5, -32(%r8,%r13,8)
vdivpd	%ymm24, %ymm6, %ymm5
vmovupd	%ymm5, (%r8,%r13,8)
addq	$64, %r13
vpaddq	%ymm20, %ymm0, %ymm0
addq	$-16, %r14
jne	LBB0_7
