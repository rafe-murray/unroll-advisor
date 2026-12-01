vpmullq	%ymm18, %ymm19, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -224(%rcx,%r11,8)
vmovups	%ymm10, -224(%rdx,%r11,8)
vpaddq	%ymm11, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -192(%rcx,%r11,8)
vmovups	%ymm10, -192(%rdx,%r11,8)
vpaddq	%ymm12, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -160(%rcx,%r11,8)
vmovups	%ymm10, -160(%rdx,%r11,8)
vpaddq	%ymm13, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -128(%rcx,%r11,8)
vmovups	%ymm10, -128(%rdx,%r11,8)
cmpq	$1184, %r11
je	LBB0_4
vpaddq	%ymm14, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -96(%rcx,%r11,8)
vmovups	%ymm10, -96(%rdx,%r11,8)
vpaddq	%ymm15, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -64(%rcx,%r11,8)
vmovups	%ymm10, -64(%rdx,%r11,8)
vpaddq	%ymm16, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, -32(%rcx,%r11,8)
vmovups	%ymm10, -32(%rdx,%r11,8)
vpaddq	%ymm17, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vpmovqd	%ymm20, %xmm20
vpmuludq	%xmm4, %xmm20, %xmm21
vpsrlq	$32, %xmm20, %xmm22
vpmuludq	%xmm4, %xmm22, %xmm22
vpermt2d	%xmm22, %xmm5, %xmm21
vpsrld	$6, %xmm21, %xmm21
vpmulld	%xmm6, %xmm21, %xmm21
vpsubd	%xmm21, %xmm20, %xmm20
vcvtdq2pd	%xmm20, %ymm20
vdivpd	%ymm7, %ymm20, %ymm20
vfmadd213pd	%ymm8, %ymm9, %ymm20
vmovupd	%ymm20, (%rcx,%r11,8)
vmovups	%ymm10, (%rdx,%r11,8)
addq	$32, %r11
vpaddq	LCPI0_14(%rip){1to4}, %ymm19, %ymm19
jmp	LBB0_7
