vpmullq	%ymm13, %ymm14, %ymm15
vpmovqd	%ymm15, %xmm15
vpsubd	%xmm12, %xmm15, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm0, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm1, %xmm17
vpsrld	$7, %xmm17, %xmm17
vpmulld	%xmm2, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm8, %ymm16, %ymm16
vmovupd	%ymm16, -96(%rcx,%rbx,8)
vpaddd	%xmm9, %xmm15, %xmm15
vpmuludq	%xmm10, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm10, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm1, %xmm16
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm11, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm3, %ymm15, %ymm15
vmovupd	%ymm15, -96(%rdx,%rbx,8)
vpaddq	%ymm19, %ymm14, %ymm15
vpmullq	%ymm13, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpsubd	%xmm12, %xmm15, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm0, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm1, %xmm17
vpsrld	$7, %xmm17, %xmm17
vpmulld	%xmm2, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm8, %ymm16, %ymm16
vmovupd	%ymm16, -64(%rcx,%rbx,8)
vpaddd	%xmm9, %xmm15, %xmm15
vpmuludq	%xmm10, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm10, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm1, %xmm16
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm11, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm3, %ymm15, %ymm15
vmovupd	%ymm15, -64(%rdx,%rbx,8)
cmpq	$992, %rbx
je	LBB0_4
vpaddq	%ymm4, %ymm14, %ymm15
vpmullq	%ymm13, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpsubd	%xmm12, %xmm15, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm0, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm1, %xmm17
vpsrld	$7, %xmm17, %xmm17
vpmulld	%xmm2, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm8, %ymm16, %ymm16
vmovupd	%ymm16, -32(%rcx,%rbx,8)
vpaddd	%xmm9, %xmm15, %xmm15
vpmuludq	%xmm10, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm10, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm1, %xmm16
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm11, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm3, %ymm15, %ymm15
vmovupd	%ymm15, -32(%rdx,%rbx,8)
vpaddq	%ymm5, %ymm14, %ymm15
vpmullq	%ymm13, %ymm15, %ymm15
vpmovqd	%ymm15, %xmm15
vpsubd	%xmm12, %xmm15, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm0, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm1, %xmm17
vpsrld	$7, %xmm17, %xmm17
vpmulld	%xmm2, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm8, %ymm16, %ymm16
vmovupd	%ymm16, (%rcx,%rbx,8)
vpaddd	%xmm9, %xmm15, %xmm15
vpmuludq	%xmm10, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm10, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm1, %xmm16
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm11, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm3, %ymm15, %ymm15
vmovupd	%ymm15, (%rdx,%rbx,8)
addq	$16, %rbx
vpaddq	%ymm20, %ymm14, %ymm14
jmp	LBB0_14
