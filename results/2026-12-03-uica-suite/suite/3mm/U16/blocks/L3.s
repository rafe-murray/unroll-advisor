vpaddq	%ymm4, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -480(%rax,%rdx,8)
vpaddq	%ymm8, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vpaddq	%ymm9, %ymm24, %ymm26
vpmullq	%ymm23, %ymm26, %ymm26
vmovupd	%ymm25, -448(%rax,%rdx,8)
vpmovqd	%ymm26, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -416(%rax,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_19
vpaddq	%ymm10, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vpaddq	%ymm11, %ymm24, %ymm26
vpmullq	%ymm23, %ymm26, %ymm26
vmovupd	%ymm25, -384(%rax,%rdx,8)
vpmovqd	%ymm26, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -352(%rax,%rdx,8)
vpaddq	%ymm12, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -320(%rax,%rdx,8)
vpaddq	%ymm13, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -288(%rax,%rdx,8)
vpaddq	%ymm14, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vpaddq	%ymm15, %ymm24, %ymm26
vpmullq	%ymm23, %ymm26, %ymm26
vmovupd	%ymm25, -256(%rax,%rdx,8)
vpmovqd	%ymm26, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -224(%rax,%rdx,8)
vpaddq	%ymm16, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -192(%rax,%rdx,8)
vpaddq	%ymm17, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -160(%rax,%rdx,8)
vpaddq	%ymm18, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vpaddq	%ymm19, %ymm24, %ymm26
vpmullq	%ymm23, %ymm26, %ymm26
vmovupd	%ymm25, -128(%rax,%rdx,8)
vpmovqd	%ymm26, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -96(%rax,%rdx,8)
vpaddq	%ymm20, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -64(%rax,%rdx,8)
vpaddq	%ymm21, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, -32(%rax,%rdx,8)
vpaddq	%ymm22, %ymm24, %ymm25
vpmullq	%ymm23, %ymm25, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vpmuludq	%xmm5, %xmm25, %xmm26
vpsrlq	$32, %xmm25, %xmm27
vpmuludq	%xmm5, %xmm27, %xmm27
vpermt2d	%xmm27, %xmm0, %xmm26
vpsrld	$6, %xmm26, %xmm26
vpmulld	%xmm6, %xmm26, %xmm26
vpsubd	%xmm26, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm25, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm1, %ymm24, %ymm24
jmp	LBB0_17
