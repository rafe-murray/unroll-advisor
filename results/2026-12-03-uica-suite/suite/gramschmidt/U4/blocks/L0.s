vpmullq	%ymm14, %ymm15, %ymm16
vpmovqd	%ymm16, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm17
vpsrlq	$32, %xmm16, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm18
vpermt2d	%xmm18, %xmm5, %xmm17
vpsrld	$6, %xmm17, %xmm17
vpaddq	%ymm11, %ymm15, %ymm18
vpmullq	%ymm14, %ymm18, %ymm18
vpmulld	%xmm6, %xmm17, %xmm17
vpmovqd	%ymm18, %xmm18
vpmuludq	%xmm4, %xmm18, %xmm19
vpsrlq	$32, %xmm18, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm20
vpermt2d	%xmm20, %xmm5, %xmm19
vpsrld	$6, %xmm19, %xmm19
vpaddq	%ymm12, %ymm15, %ymm20
vpmullq	%ymm14, %ymm20, %ymm20
vpmulld	%xmm6, %xmm19, %xmm19
vpsubd	%xmm17, %xmm16, %xmm16
vpmovqd	%ymm20, %xmm17
vpmuludq	%xmm4, %xmm17, %xmm20
vpsrlq	$32, %xmm17, %xmm21
vpmuludq	%xmm4, %xmm21, %xmm21
vpsubd	%xmm19, %xmm18, %xmm18
vpermt2d	%xmm21, %xmm5, %xmm20
vcvtdq2pd	%xmm16, %ymm16
vcvtdq2pd	%xmm18, %ymm18
vdivpd	%ymm7, %ymm16, %ymm16
vfmadd213pd	%ymm8, %ymm9, %ymm16
vdivpd	%ymm7, %ymm18, %ymm18
vfmadd213pd	%ymm8, %ymm9, %ymm18
vpsrld	$6, %xmm20, %xmm19
vmovupd	%ymm16, -96(%rcx,%r11,8)
vpmulld	%xmm6, %xmm19, %xmm16
vpsubd	%xmm16, %xmm17, %xmm16
vpaddq	%ymm13, %ymm15, %ymm17
vmovups	%ymm10, -96(%rdx,%r11,8)
vpmullq	%ymm14, %ymm17, %ymm17
vpmovqd	%ymm17, %xmm17
vmovupd	%ymm18, -64(%rcx,%r11,8)
vpmuludq	%xmm4, %xmm17, %xmm18
vpsrlq	$32, %xmm17, %xmm19
vpmuludq	%xmm4, %xmm19, %xmm19
vpermt2d	%xmm19, %xmm5, %xmm18
vmovups	%ymm10, -64(%rdx,%r11,8)
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vfmadd213pd	%ymm8, %ymm9, %ymm16
vmovupd	%ymm16, -32(%rcx,%r11,8)
vpsrld	$6, %xmm18, %xmm16
vpmulld	%xmm6, %xmm16, %xmm16
vpsubd	%xmm16, %xmm17, %xmm16
vmovups	%ymm10, -32(%rdx,%r11,8)
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm7, %ymm16, %ymm16
vfmadd213pd	%ymm8, %ymm9, %ymm16
vmovupd	%ymm16, (%rcx,%r11,8)
vmovups	%ymm10, (%rdx,%r11,8)
addq	$16, %r11
vpaddq	LCPI0_10(%rip){1to4}, %ymm15, %ymm15
cmpq	$1200, %r11
jne	LBB0_5
