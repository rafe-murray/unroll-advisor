vpmullq	%ymm20, %ymm21, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -480(%rax,%rdx,8)
vpaddq	%ymm25, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -448(%rax,%rdx,8)
vpaddq	%ymm1, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vpaddq	%ymm2, %ymm21, %ymm23
vpmullq	%ymm20, %ymm23, %ymm23
vmovupd	%ymm22, -416(%rax,%rdx,8)
vpmovqd	%ymm23, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -384(%rax,%rdx,8)
vpaddq	%ymm26, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -352(%rax,%rdx,8)
vpaddq	%ymm3, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -320(%rax,%rdx,8)
vpaddq	%ymm4, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vpaddq	%ymm5, %ymm21, %ymm23
vpmullq	%ymm20, %ymm23, %ymm23
vmovupd	%ymm22, -288(%rax,%rdx,8)
vpmovqd	%ymm23, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -256(%rax,%rdx,8)
vpaddq	%ymm6, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -224(%rax,%rdx,8)
vpaddq	%ymm7, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -192(%rax,%rdx,8)
vpaddq	%ymm8, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vpaddq	%ymm9, %ymm21, %ymm23
vpmullq	%ymm20, %ymm23, %ymm23
vmovupd	%ymm22, -160(%rax,%rdx,8)
vpmovqd	%ymm23, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -128(%rax,%rdx,8)
cmpq	$1152, %rdx
je	LBB0_9
vpaddq	%ymm10, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -96(%rax,%rdx,8)
vpaddq	%ymm11, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -64(%rax,%rdx,8)
vpaddq	%ymm12, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, -32(%rax,%rdx,8)
vpaddq	%ymm13, %ymm21, %ymm22
vpmullq	%ymm20, %ymm22, %ymm22
vpmovqd	%ymm22, %xmm22
vpaddd	%xmm16, %xmm22, %xmm22
vpmuludq	%xmm17, %xmm22, %xmm23
vpsrlq	$32, %xmm22, %xmm24
vpmuludq	%xmm17, %xmm24, %xmm24
vpermt2d	%xmm24, %xmm0, %xmm23
vpsrld	$6, %xmm23, %xmm23
vpmulld	%xmm18, %xmm23, %xmm23
vpsubd	%xmm23, %xmm22, %xmm22
vcvtdq2pd	%xmm22, %ymm22
vdivpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm22, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm14, %ymm21, %ymm21
jmp	LBB0_7
