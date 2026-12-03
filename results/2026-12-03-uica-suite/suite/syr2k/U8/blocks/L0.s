vpmullq	%ymm17, %ymm18, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -224(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -224(%rdx,%rbx,8)
vpaddq	%ymm23, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -192(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -192(%rdx,%rbx,8)
cmpq	$992, %rbx
je	LBB0_4
vpaddq	%ymm4, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -160(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -160(%rdx,%rbx,8)
vpaddq	%ymm5, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -128(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -128(%rdx,%rbx,8)
vpaddq	%ymm6, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -96(%rdx,%rbx,8)
vpaddq	%ymm7, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -64(%rdx,%rbx,8)
vpaddq	%ymm8, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, -32(%rdx,%rbx,8)
vpaddq	%ymm9, %ymm18, %ymm19
vpmullq	%ymm17, %ymm19, %ymm19
vpmovqd	%ymm19, %xmm19
vpsubd	%xmm16, %xmm19, %xmm20
vpmuludq	%xmm0, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm0, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm1, %xmm21
vpsrld	$7, %xmm21, %xmm21
vpmulld	%xmm2, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm12, %ymm20, %ymm20
vmovupd	%ymm20, (%rcx,%rbx,8)
vpaddd	%xmm13, %xmm19, %xmm19
vpmuludq	%xmm14, %xmm19, %xmm20
vpsrlq	$32, %xmm19, %xmm21
vpmuludq	%xmm14, %xmm21, %xmm21
vpermt2d	%xmm21, %xmm1, %xmm20
vpsrld	$6, %xmm20, %xmm20
vpmulld	%xmm15, %xmm20, %xmm20
vpsubd	%xmm20, %xmm19, %xmm19
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm19, (%rdx,%rbx,8)
addq	$32, %rbx
vpaddq	%ymm24, %ymm18, %ymm18
jmp	LBB0_10
