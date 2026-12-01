vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpsubd	%xmm9, %xmm14, %xmm15
vpmuludq	%xmm2, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm3, %xmm16
vpsrld	$10, %xmm16, %xmm16
vpmulld	%xmm4, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm7, %ymm15, %ymm15
vmovupd	%ymm15, -32(%rcx,%r10,8)
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm3, %xmm15
vpsrld	$10, %xmm15, %xmm15
vpmulld	%xmm4, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rdx,%r10,8)
cmpq	$1296, %r10
je	LBB0_4
vpaddq	%ymm10, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpsubd	%xmm9, %xmm14, %xmm15
vpmuludq	%xmm2, %xmm15, %xmm16
vpsrlq	$32, %xmm15, %xmm17
vpmuludq	%xmm2, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm3, %xmm16
vpsrld	$10, %xmm16, %xmm16
vpmulld	%xmm4, %xmm16, %xmm16
vpsubd	%xmm16, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm7, %ymm15, %ymm15
vmovupd	%ymm15, (%rcx,%r10,8)
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm2, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm2, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm3, %xmm15
vpsrld	$10, %xmm15, %xmm15
vpmulld	%xmm4, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, (%rdx,%r10,8)
addq	$8, %r10
vpaddq	%ymm11, %ymm13, %ymm13
jmp	LBB0_18
