vpaddq	%ymm21, %ymm0, %ymm11
vpmovqd	%ymm11, %xmm11
vpmuludq	%xmm15, %xmm11, %xmm1
vpsrlq	$32, %xmm11, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm1
vpandd	%xmm17, %xmm1, %xmm12
vpsrld	$7, %xmm1, %xmm1
vpslld	$5, %xmm1, %xmm1
vpaddd	%xmm1, %xmm12, %xmm1
vpsubd	%xmm1, %xmm11, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -480(%rdx,%rdi,8)
vpaddq	%ymm22, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -448(%rdx,%rdi,8)
vpaddq	%ymm23, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -416(%rdx,%rdi,8)
vpaddq	%ymm24, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -384(%rdx,%rdi,8)
vpaddq	%ymm25, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -352(%rdx,%rdi,8)
vpaddq	%ymm26, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -320(%rdx,%rdi,8)
vpaddq	%ymm27, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -288(%rdx,%rdi,8)
vpaddq	%ymm28, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpandd	%xmm17, %xmm11, %xmm12
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm11
vpaddd	%xmm11, %xmm12, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -256(%rdx,%rdi,8)
cmpq	$128, %rdi
je	LBB1_5
vpaddq	%ymm29, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -224(%rdx,%rdi,8)
vpaddq	%ymm30, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -192(%rdx,%rdi,8)
vpaddq	%ymm31, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -160(%rdx,%rdi,8)
vpaddq	%ymm20, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -128(%rdx,%rdi,8)
vpaddq	%ymm7, %ymm0, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -96(%rdx,%rdi,8)
vpaddq	%ymm0, %ymm8, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -64(%rdx,%rdi,8)
vpaddq	%ymm0, %ymm9, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, -32(%rdx,%rdi,8)
vpaddq	%ymm0, %ymm10, %ymm1
vpmovqd	%ymm1, %xmm1
vpmuludq	%xmm1, %xmm15, %xmm11
vpsrlq	$32, %xmm1, %xmm12
vpmuludq	%xmm15, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm16, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpslld	$5, %xmm11, %xmm12
vpslld	$7, %xmm11, %xmm11
vpaddd	%xmm12, %xmm11, %xmm11
vpsubd	%xmm11, %xmm1, %xmm1
vcvtdq2pd	%xmm1, %ymm1
vdivpd	%ymm18, %ymm1, %ymm1
vmovupd	%ymm1, (%rdx,%rdi,8)
addq	$64, %rdi
vpaddq	%ymm19, %ymm0, %ymm0
jmp	LBB1_3
