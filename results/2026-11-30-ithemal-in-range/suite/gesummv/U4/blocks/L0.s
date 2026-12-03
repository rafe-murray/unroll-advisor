vpmullq	%ymm14, %ymm15, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm11, %xmm16, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm2, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm3, %xmm18
vpsrld	$10, %xmm18, %xmm18
vpmulld	%xmm4, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -96(%rcx,%r10,8)
vpaddd	%xmm8, %xmm16, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm2, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm3, %xmm17
vpsrld	$10, %xmm17, %xmm17
vpmulld	%xmm4, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vmovupd	%ymm16, -96(%rdx,%r10,8)
cmpq	$1296, %r10
je	LBB0_4
vpaddq	%ymm9, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm11, %xmm16, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm2, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm3, %xmm18
vpsrld	$10, %xmm18, %xmm18
vpmulld	%xmm4, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -64(%rcx,%r10,8)
vpaddd	%xmm8, %xmm16, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm2, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm3, %xmm17
vpsrld	$10, %xmm17, %xmm17
vpmulld	%xmm4, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vmovupd	%ymm16, -64(%rdx,%r10,8)
vpaddq	%ymm10, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm11, %xmm16, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm2, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm3, %xmm18
vpsrld	$10, %xmm18, %xmm18
vpmulld	%xmm4, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, -32(%rcx,%r10,8)
vpaddd	%xmm8, %xmm16, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm2, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm3, %xmm17
vpsrld	$10, %xmm17, %xmm17
vpmulld	%xmm4, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vmovupd	%ymm16, -32(%rdx,%r10,8)
vpaddq	%ymm12, %ymm15, %ymm16
vpmullq	%ymm14, %ymm16, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm11, %xmm16, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm2, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm3, %xmm18
vpsrld	$10, %xmm18, %xmm18
vpmulld	%xmm4, %xmm18, %xmm18
vpsubd	%xmm18, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm17, (%rcx,%r10,8)
vpaddd	%xmm8, %xmm16, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm2, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm3, %xmm17
vpsrld	$10, %xmm17, %xmm17
vpmulld	%xmm4, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vmovupd	%ymm16, (%rdx,%r10,8)
addq	$16, %r10
vpaddq	%ymm13, %ymm15, %ymm15
jmp	LBB0_18
