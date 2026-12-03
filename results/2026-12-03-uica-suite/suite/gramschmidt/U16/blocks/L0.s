vpmullq	%ymm26, %ymm27, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -480(%rcx,%r11,8)
vmovups	%ymm10, -480(%rdx,%r11,8)
vpaddq	%ymm11, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -448(%rcx,%r11,8)
vmovups	%ymm10, -448(%rdx,%r11,8)
vpaddq	%ymm12, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -416(%rcx,%r11,8)
vmovups	%ymm10, -416(%rdx,%r11,8)
vpaddq	%ymm13, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -384(%rcx,%r11,8)
vmovups	%ymm10, -384(%rdx,%r11,8)
vpaddq	%ymm14, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -352(%rcx,%r11,8)
vmovups	%ymm10, -352(%rdx,%r11,8)
vpaddq	%ymm15, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -320(%rcx,%r11,8)
vmovups	%ymm10, -320(%rdx,%r11,8)
vpaddq	%ymm16, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -288(%rcx,%r11,8)
vmovups	%ymm10, -288(%rdx,%r11,8)
vpaddq	%ymm17, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -256(%rcx,%r11,8)
vmovups	%ymm10, -256(%rdx,%r11,8)
vpaddq	%ymm18, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -224(%rcx,%r11,8)
vmovups	%ymm10, -224(%rdx,%r11,8)
vpaddq	%ymm19, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -192(%rcx,%r11,8)
vmovups	%ymm10, -192(%rdx,%r11,8)
vpaddq	%ymm20, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -160(%rcx,%r11,8)
vmovups	%ymm10, -160(%rdx,%r11,8)
vpaddq	%ymm21, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -128(%rcx,%r11,8)
vmovups	%ymm10, -128(%rdx,%r11,8)
cmpq	$1152, %r11
je	LBB0_4
vpaddq	%ymm22, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -96(%rcx,%r11,8)
vmovups	%ymm10, -96(%rdx,%r11,8)
vpaddq	%ymm23, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -64(%rcx,%r11,8)
vmovups	%ymm10, -64(%rdx,%r11,8)
vpaddq	%ymm24, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, -32(%rcx,%r11,8)
vmovups	%ymm10, -32(%rdx,%r11,8)
vpaddq	%ymm25, %ymm27, %ymm28
vpmullq	%ymm26, %ymm28, %ymm28
vpmovqd	%ymm28, %xmm28
vpmuludq	%xmm4, %xmm28, %xmm29
vpsrlq	$32, %xmm28, %xmm30
vpmuludq	%xmm4, %xmm30, %xmm30
vpermt2d	%xmm30, %xmm5, %xmm29
vpsrld	$6, %xmm29, %xmm29
vpmulld	%xmm6, %xmm29, %xmm29
vpsubd	%xmm29, %xmm28, %xmm28
vcvtdq2pd	%xmm28, %ymm28
vdivpd	%ymm7, %ymm28, %ymm28
vfmadd213pd	%ymm8, %ymm9, %ymm28
vmovupd	%ymm28, (%rcx,%r11,8)
vmovups	%ymm10, (%rdx,%r11,8)
addq	$64, %r11
vpaddq	LCPI0_22(%rip){1to4}, %ymm27, %ymm27
jmp	LBB0_7
