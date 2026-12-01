vpmullq	%ymm13, %ymm14, %ymm15
vpmovqd	%ymm15, %xmm16
vpmuludq	%xmm7, %xmm16, %xmm15
vpsrlq	$32, %xmm16, %xmm17
vpmuludq	%xmm7, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm8, %xmm15
vpandd	%xmm9, %xmm15, %xmm17
vpsrld	$7, %xmm15, %xmm18
vpaddq	%ymm0, %ymm14, %ymm15
vpmullq	%ymm13, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpslld	$5, %xmm18, %xmm18
vpmuludq	%xmm7, %xmm15, %xmm19
vpsrlq	$32, %xmm15, %xmm20
vpmuludq	%xmm7, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm8, %xmm19
vpandd	%xmm9, %xmm19, %xmm20
vpsrld	$7, %xmm19, %xmm19
vpaddq	%ymm1, %ymm14, %ymm21
vpmullq	%ymm13, %ymm21, %ymm21
vpmovqd	%ymm21, %xmm21
vpaddd	%xmm18, %xmm17, %xmm17
vpmuludq	%xmm7, %xmm21, %xmm18
vpsrlq	$32, %xmm21, %xmm22
vpmuludq	%xmm7, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm8, %xmm18
vpandd	%xmm9, %xmm18, %xmm22
vpslld	$5, %xmm19, %xmm19
vpsrld	$7, %xmm18, %xmm18
vpaddq	%ymm2, %ymm14, %ymm23
vpmullq	%ymm13, %ymm23, %ymm23
vpslld	$5, %xmm18, %xmm18
vpmovqd	%ymm23, %xmm23
vpmuludq	%xmm7, %xmm23, %xmm24
vpsrlq	$32, %xmm23, %xmm25
vpmuludq	%xmm7, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm8, %xmm24
vpsubd	%xmm17, %xmm16, %xmm16
vpandd	%xmm9, %xmm24, %xmm17
vpaddq	%ymm3, %ymm14, %ymm25
vpmullq	%ymm13, %ymm25, %ymm25
vpaddd	%xmm19, %xmm20, %xmm19
vpsrld	$7, %xmm24, %xmm20
vpslld	$5, %xmm20, %xmm20
vpmovqd	%ymm25, %xmm24
vpmuludq	%xmm7, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpaddd	%xmm18, %xmm22, %xmm18
vpmuludq	%xmm7, %xmm26, %xmm22
vpermt2d	%xmm22, %xmm8, %xmm25
vpandd	%xmm9, %xmm25, %xmm22
vpsrld	$7, %xmm25, %xmm25
vpslld	$5, %xmm25, %xmm25
vpaddd	%xmm20, %xmm17, %xmm17
vpaddd	%xmm25, %xmm22, %xmm20
vpaddq	%ymm4, %ymm14, %ymm22
vpmullq	%ymm13, %ymm22, %ymm22
vpsubd	%xmm19, %xmm15, %xmm15
vpmovqd	%ymm22, %xmm19
vpmuludq	%xmm7, %xmm19, %xmm22
vpsrlq	$32, %xmm19, %xmm25
vpmuludq	%xmm7, %xmm25, %xmm25
vpermt2d	%xmm25, %xmm8, %xmm22
vpsubd	%xmm18, %xmm21, %xmm18
vpandd	%xmm9, %xmm22, %xmm21
vpsrld	$7, %xmm22, %xmm22
vpslld	$5, %xmm22, %xmm22
vpaddd	%xmm22, %xmm21, %xmm21
vpaddq	%ymm5, %ymm14, %ymm22
vpsubd	%xmm17, %xmm23, %xmm17
vpmullq	%ymm13, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpmuludq	%xmm7, %xmm22, %xmm23
vpsubd	%xmm20, %xmm24, %xmm20
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm7, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm8, %xmm23
vpandd	%xmm9, %xmm23, %xmm24
vpsrld	$7, %xmm23, %xmm23
vpsubd	%xmm21, %xmm19, %xmm19
vpslld	$5, %xmm23, %xmm21
vpaddd	%xmm21, %xmm24, %xmm21
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm10, %ymm16, %ymm16
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm10, %ymm15, %ymm15
vdivpd	%ymm10, %ymm18, %ymm18
vdivpd	%ymm10, %ymm17, %ymm17
vcvtdq2pd	%xmm20, %ymm20
vmovupd	%ymm16, -224(%rax,%rdx,8)
vdivpd	%ymm10, %ymm20, %ymm16
vcvtdq2pd	%xmm19, %ymm19
vpsubd	%xmm21, %xmm22, %xmm20
vmovupd	%ymm15, -192(%rax,%rdx,8)
vpaddq	%ymm6, %ymm14, %ymm15
vpmullq	%ymm13, %ymm15, %ymm15
vmovupd	%ymm18, -160(%rax,%rdx,8)
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm7, %xmm15, %xmm18
vpsrlq	$32, %xmm15, %xmm21
vpmuludq	%xmm7, %xmm21, %xmm21
vmovupd	%ymm17, -128(%rax,%rdx,8)
vpermt2d	%xmm21, %xmm8, %xmm18
vpandd	%xmm9, %xmm18, %xmm17
vpsrld	$7, %xmm18, %xmm18
vpslld	$5, %xmm18, %xmm18
vmovupd	%ymm16, -96(%rax,%rdx,8)
vpaddd	%xmm18, %xmm17, %xmm16
vdivpd	%ymm10, %ymm19, %ymm17
vcvtdq2pd	%xmm20, %ymm18
vmovupd	%ymm17, -64(%rax,%rdx,8)
vdivpd	%ymm10, %ymm18, %ymm17
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vmovupd	%ymm17, -32(%rax,%rdx,8)
vdivpd	%ymm10, %ymm15, %ymm15
vmovupd	%ymm15, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm11, %ymm14, %ymm14
cmpq	$160, %rdx
jne	LBB1_8
