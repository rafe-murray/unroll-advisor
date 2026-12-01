vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddq	%ymm11, %ymm13, %ymm15
vpmullq	%ymm12, %ymm15, %ymm15
vpmuludq	%xmm4, %xmm14, %xmm16
vpsrlq	$32, %xmm14, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm17
vpmovqd	%ymm15, %xmm15
vpmuludq	%xmm4, %xmm15, %xmm18
vpsrlq	$32, %xmm15, %xmm19
vpermt2d	%xmm17, %xmm5, %xmm16
vpmuludq	%xmm4, %xmm19, %xmm17
vpermt2d	%xmm17, %xmm5, %xmm18
vpsrld	$6, %xmm16, %xmm16
vpmulld	%xmm6, %xmm16, %xmm16
vpsubd	%xmm16, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vfmadd213pd	%ymm8, %ymm9, %ymm14
vmovupd	%ymm14, -32(%rcx,%r11,8)
vpsrld	$6, %xmm18, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm15, %xmm14
vmovups	%ymm10, -32(%rdx,%r11,8)
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vfmadd213pd	%ymm8, %ymm9, %ymm14
vmovupd	%ymm14, (%rcx,%r11,8)
vmovups	%ymm10, (%rdx,%r11,8)
addq	$8, %r11
vpaddq	LCPI0_8(%rip){1to4}, %ymm13, %ymm13
cmpq	$1200, %r11
jne	LBB0_5
