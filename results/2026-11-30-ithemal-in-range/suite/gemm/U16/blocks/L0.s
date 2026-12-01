vpmullq	%ymm22, %ymm23, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -480(%rax,%rdx,8)
vpaddq	%ymm7, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm8, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -448(%rax,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -416(%rax,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_4
vpaddq	%ymm9, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm10, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -384(%rax,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -352(%rax,%rdx,8)
vpaddq	%ymm11, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -320(%rax,%rdx,8)
vpaddq	%ymm12, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -288(%rax,%rdx,8)
vpaddq	%ymm13, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm14, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -256(%rax,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -224(%rax,%rdx,8)
vpaddq	%ymm15, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -192(%rax,%rdx,8)
vpaddq	%ymm16, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -160(%rax,%rdx,8)
vpaddq	%ymm17, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vpaddq	%ymm18, %ymm23, %ymm25
vpmullq	%ymm22, %ymm25, %ymm25
vmovupd	%ymm24, -128(%rax,%rdx,8)
vpmovqd	%ymm25, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -96(%rax,%rdx,8)
vpaddq	%ymm19, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -64(%rax,%rdx,8)
vpaddq	%ymm20, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, -32(%rax,%rdx,8)
vpaddq	%ymm21, %ymm23, %ymm24
vpmullq	%ymm22, %ymm24, %ymm24
vpmovqd	%ymm24, %xmm24
vpsubd	%xmm3, %xmm24, %xmm24
vpmuludq	%xmm4, %xmm24, %xmm25
vpsrlq	$32, %xmm24, %xmm26
vpmuludq	%xmm4, %xmm26, %xmm26
vpermt2d	%xmm26, %xmm0, %xmm25
vpsrld	$6, %xmm25, %xmm25
vpmulld	%xmm5, %xmm25, %xmm25
vpsubd	%xmm25, %xmm24, %xmm24
vcvtdq2pd	%xmm24, %ymm24
vdivpd	%ymm6, %ymm24, %ymm24
vmovupd	%ymm24, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm1, %ymm23, %ymm23
jmp	LBB0_2
