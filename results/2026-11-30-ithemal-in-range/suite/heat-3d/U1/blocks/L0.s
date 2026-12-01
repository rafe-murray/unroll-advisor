vpsubq	%ymm12, %ymm11, %ymm13
vpsubq	%ymm3, %ymm13, %ymm14
vpsubq	%ymm4, %ymm13, %ymm15
vpsubq	%ymm5, %ymm13, %ymm16
vcvtqq2pd	%ymm13, %ymm13
vcvtqq2pd	%ymm14, %ymm14
vcvtqq2pd	%ymm15, %ymm15
vcvtqq2pd	%ymm16, %ymm16
vmulpd	%ymm6, %ymm13, %ymm13
vmulpd	%ymm6, %ymm14, %ymm14
vmulpd	%ymm6, %ymm15, %ymm15
vmulpd	%ymm6, %ymm16, %ymm16
vdivpd	%ymm7, %ymm13, %ymm13
vdivpd	%ymm7, %ymm14, %ymm14
vdivpd	%ymm7, %ymm15, %ymm15
vdivpd	%ymm7, %ymm16, %ymm16
vmovupd	%ymm13, -96(%rdx,%r8,8)
vmovupd	%ymm14, -64(%rdx,%r8,8)
vmovupd	%ymm15, -32(%rdx,%r8,8)
vmovupd	%ymm16, (%rdx,%r8,8)
vmovupd	%ymm13, -96(%rcx,%r8,8)
vmovupd	%ymm14, -64(%rcx,%r8,8)
vmovupd	%ymm15, -32(%rcx,%r8,8)
vmovupd	%ymm16, (%rcx,%r8,8)
addq	$16, %r8
vpaddq	%ymm8, %ymm12, %ymm12
cmpq	$112, %r8
jne	LBB0_6
