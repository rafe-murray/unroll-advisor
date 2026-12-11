vpmullq	%ymm21, %ymm22, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -480(%rax,%rdx,8)
vpaddq	%ymm8, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -448(%rax,%rdx,8)
vpaddq	%ymm9, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vpaddq	%ymm10, %ymm22, %ymm1
vpmullq	%ymm21, %ymm1, %ymm1
vmovupd	%ymm0, -416(%rax,%rdx,8)
vpmovqd	%ymm1, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -384(%rax,%rdx,8)
vpaddq	%ymm11, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -352(%rax,%rdx,8)
vpaddq	%ymm4, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -320(%rax,%rdx,8)
vpaddq	%ymm5, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vpaddq	%ymm6, %ymm22, %ymm1
vpmullq	%ymm21, %ymm1, %ymm1
vmovupd	%ymm0, -288(%rax,%rdx,8)
vpmovqd	%ymm1, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm7
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm7, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -256(%rax,%rdx,8)
cmpq	$128, %rdx
je	LBB1_11
vpaddq	LCPI1_7(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -224(%rax,%rdx,8)
vpaddq	LCPI1_8(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -192(%rax,%rdx,8)
vpaddq	LCPI1_9(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -160(%rax,%rdx,8)
vpaddq	LCPI1_10(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vpaddq	LCPI1_11(%rip){1to4}, %ymm22, %ymm1
vpmullq	%ymm21, %ymm1, %ymm1
vmovupd	%ymm0, -128(%rax,%rdx,8)
vpmovqd	%ymm1, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -96(%rax,%rdx,8)
vpaddq	LCPI1_12(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -64(%rax,%rdx,8)
vpaddq	LCPI1_13(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, -32(%rax,%rdx,8)
vpaddq	LCPI1_14(%rip){1to4}, %ymm22, %ymm0
vpmullq	%ymm21, %ymm0, %ymm0
vpmovqd	%ymm0, %xmm0
vpmuludq	%xmm0, %xmm15, %xmm1
vpsrlq	$32, %xmm0, %xmm7
vpmuludq	%xmm7, %xmm15, %xmm7
vpermt2d	%xmm7, %xmm16, %xmm1
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm7
vpslld	$7, %xmm1, %xmm1
vpaddd	%xmm7, %xmm1, %xmm1
vpsubd	%xmm1, %xmm0, %xmm0
vcvtdq2pd	%xmm0, %ymm0
vdivpd	%ymm18, %ymm0, %ymm0
vmovupd	%ymm0, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm19, %ymm22, %ymm22
jmp	LBB1_9
