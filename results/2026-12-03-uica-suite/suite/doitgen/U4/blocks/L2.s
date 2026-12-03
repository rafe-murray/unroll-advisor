vpaddq	%ymm9, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm3, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm4, %xmm15
vpandd	%xmm5, %xmm15, %xmm16
vpsrld	$7, %xmm15, %xmm15
vpslld	$5, %xmm15, %xmm15
vpaddq	%ymm10, %ymm13, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpaddd	%xmm15, %xmm16, %xmm15
vpsrlq	$32, %xmm17, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm4, %xmm18
vpandd	%xmm5, %xmm18, %xmm16
vpsrld	$7, %xmm18, %xmm18
vpsubd	%xmm15, %xmm14, %xmm14
vpslld	$5, %xmm18, %xmm15
vpaddd	%xmm15, %xmm16, %xmm15
vpaddq	%ymm11, %ymm13, %ymm16
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm18
vpsubd	%xmm15, %xmm17, %xmm15
vpsrlq	$32, %xmm16, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm17
vpermt2d	%xmm17, %xmm4, %xmm18
vpandd	%xmm5, %xmm18, %xmm17
vcvtdq2pd	%xmm14, %ymm14
vpsrld	$7, %xmm18, %xmm18
vpslld	$5, %xmm18, %xmm18
vpaddd	%xmm18, %xmm17, %xmm17
vpsubd	%xmm17, %xmm16, %xmm16
vcvtdq2pd	%xmm15, %ymm15
vpaddq	%ymm12, %ymm13, %ymm17
vpmovqd	%ymm17, %xmm17
vpmuludq	%xmm3, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm3, %xmm19, %xmm19
vdivpd	%ymm6, %ymm14, %ymm14
vpermt2d	%xmm19, %xmm4, %xmm18
vpandd	%xmm5, %xmm18, %xmm19
vpsrld	$7, %xmm18, %xmm18
vpslld	$5, %xmm18, %xmm18
vmovupd	%ymm14, -96(%rdx,%rdi,8)
vpaddd	%xmm18, %xmm19, %xmm14
vdivpd	%ymm6, %ymm15, %ymm15
vcvtdq2pd	%xmm16, %ymm16
vmovupd	%ymm15, -64(%rdx,%rdi,8)
vdivpd	%ymm6, %ymm16, %ymm15
vpsubd	%xmm14, %xmm17, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vmovupd	%ymm15, -32(%rdx,%rdi,8)
vdivpd	%ymm6, %ymm14, %ymm14
vmovupd	%ymm14, (%rdx,%rdi,8)
addq	$16, %rdi
vpaddq	%ymm7, %ymm13, %ymm13
cmpq	$160, %rdi
jne	LBB1_3
