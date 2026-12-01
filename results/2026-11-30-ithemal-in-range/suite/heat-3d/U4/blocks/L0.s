vpsubq	%ymm24, %ymm23, %ymm25
vpsubq	%ymm3, %ymm25, %ymm26
vpsubq	%ymm4, %ymm25, %ymm27
vpsubq	%ymm5, %ymm25, %ymm28
vcvtqq2pd	%ymm25, %ymm29
vcvtqq2pd	%ymm26, %ymm26
vcvtqq2pd	%ymm27, %ymm27
vcvtqq2pd	%ymm28, %ymm28
vmulpd	%ymm6, %ymm29, %ymm29
vmulpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm6, %ymm27, %ymm27
vmulpd	%ymm6, %ymm28, %ymm28
vdivpd	%ymm7, %ymm29, %ymm29
vdivpd	%ymm7, %ymm26, %ymm26
vdivpd	%ymm7, %ymm27, %ymm27
vdivpd	%ymm7, %ymm28, %ymm28
vmovupd	%ymm29, -480(%rcx,%r9,8)
vmovupd	%ymm26, -448(%rcx,%r9,8)
vmovupd	%ymm27, -416(%rcx,%r9,8)
vmovupd	%ymm28, -384(%rcx,%r9,8)
vmovupd	%ymm29, -480(%rdx,%r9,8)
vmovupd	%ymm26, -448(%rdx,%r9,8)
vmovupd	%ymm27, -416(%rdx,%r9,8)
vmovupd	%ymm28, -384(%rdx,%r9,8)
vpsubq	%ymm8, %ymm25, %ymm26
vpsubq	%ymm9, %ymm25, %ymm27
vpsubq	%ymm10, %ymm25, %ymm28
vpsubq	%ymm11, %ymm25, %ymm29
vcvtqq2pd	%ymm26, %ymm26
vcvtqq2pd	%ymm27, %ymm27
vcvtqq2pd	%ymm28, %ymm28
vcvtqq2pd	%ymm29, %ymm29
vmulpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm6, %ymm27, %ymm27
vmulpd	%ymm6, %ymm28, %ymm28
vmulpd	%ymm6, %ymm29, %ymm29
vdivpd	%ymm7, %ymm26, %ymm26
vdivpd	%ymm7, %ymm27, %ymm27
vdivpd	%ymm7, %ymm28, %ymm28
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm26, -352(%rcx,%r9,8)
vmovupd	%ymm27, -320(%rcx,%r9,8)
vmovupd	%ymm28, -288(%rcx,%r9,8)
vmovupd	%ymm29, -256(%rcx,%r9,8)
vmovupd	%ymm26, -352(%rdx,%r9,8)
vmovupd	%ymm27, -320(%rdx,%r9,8)
vmovupd	%ymm28, -288(%rdx,%r9,8)
vmovupd	%ymm29, -256(%rdx,%r9,8)
vpsubq	%ymm12, %ymm25, %ymm26
vpsubq	%ymm13, %ymm25, %ymm27
vpsubq	%ymm14, %ymm25, %ymm28
vpsubq	%ymm15, %ymm25, %ymm29
vcvtqq2pd	%ymm26, %ymm26
vcvtqq2pd	%ymm27, %ymm27
vcvtqq2pd	%ymm28, %ymm28
vcvtqq2pd	%ymm29, %ymm29
vmulpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm6, %ymm27, %ymm27
vmulpd	%ymm6, %ymm28, %ymm28
vmulpd	%ymm6, %ymm29, %ymm29
vdivpd	%ymm7, %ymm26, %ymm26
vdivpd	%ymm7, %ymm27, %ymm27
vdivpd	%ymm7, %ymm28, %ymm28
vdivpd	%ymm7, %ymm29, %ymm29
vmovupd	%ymm26, -224(%rcx,%r9,8)
vmovupd	%ymm27, -192(%rcx,%r9,8)
vmovupd	%ymm28, -160(%rcx,%r9,8)
vmovupd	%ymm29, -128(%rcx,%r9,8)
vmovupd	%ymm26, -224(%rdx,%r9,8)
vmovupd	%ymm27, -192(%rdx,%r9,8)
vmovupd	%ymm28, -160(%rdx,%r9,8)
vmovupd	%ymm29, -128(%rdx,%r9,8)
cmpq	$64, %r9
je	LBB0_8
vpsubq	%ymm18, %ymm25, %ymm26
vpsubq	%ymm19, %ymm25, %ymm27
vpsubq	%ymm20, %ymm25, %ymm28
vpsubq	%ymm21, %ymm25, %ymm25
vcvtqq2pd	%ymm26, %ymm26
vcvtqq2pd	%ymm27, %ymm27
vcvtqq2pd	%ymm28, %ymm28
vcvtqq2pd	%ymm25, %ymm25
vmulpd	%ymm6, %ymm26, %ymm26
vmulpd	%ymm6, %ymm27, %ymm27
vmulpd	%ymm6, %ymm28, %ymm28
vmulpd	%ymm6, %ymm25, %ymm25
vdivpd	%ymm7, %ymm26, %ymm26
vdivpd	%ymm7, %ymm27, %ymm27
vdivpd	%ymm7, %ymm28, %ymm28
vdivpd	%ymm7, %ymm25, %ymm25
vmovupd	%ymm26, -96(%rcx,%r9,8)
vmovupd	%ymm27, -64(%rcx,%r9,8)
vmovupd	%ymm28, -32(%rcx,%r9,8)
vmovupd	%ymm25, (%rcx,%r9,8)
vmovupd	%ymm26, -96(%rdx,%r9,8)
vmovupd	%ymm27, -64(%rdx,%r9,8)
vmovupd	%ymm28, -32(%rdx,%r9,8)
vmovupd	%ymm25, (%rdx,%r9,8)
addq	$64, %r9
vpaddq	%ymm22, %ymm24, %ymm24
jmp	LBB0_6
