vpsubq	%ymm16, %ymm15, %ymm17
vpsubq	%ymm3, %ymm17, %ymm18
vpsubq	%ymm4, %ymm17, %ymm19
vpsubq	%ymm5, %ymm17, %ymm20
vcvtqq2pd	%ymm17, %ymm21
vcvtqq2pd	%ymm18, %ymm18
vcvtqq2pd	%ymm19, %ymm19
vcvtqq2pd	%ymm20, %ymm20
vmulpd	%ymm6, %ymm21, %ymm21
vmulpd	%ymm6, %ymm18, %ymm18
vmulpd	%ymm6, %ymm19, %ymm19
vmulpd	%ymm6, %ymm20, %ymm20
vdivpd	%ymm7, %ymm21, %ymm21
vdivpd	%ymm7, %ymm18, %ymm18
vdivpd	%ymm7, %ymm19, %ymm19
vdivpd	%ymm7, %ymm20, %ymm20
vmovupd	%ymm21, -224(%rcx,%r9,8)
vmovupd	%ymm18, -192(%rcx,%r9,8)
vmovupd	%ymm19, -160(%rcx,%r9,8)
vmovupd	%ymm20, -128(%rcx,%r9,8)
vmovupd	%ymm21, -224(%rdx,%r9,8)
vmovupd	%ymm18, -192(%rdx,%r9,8)
vmovupd	%ymm19, -160(%rdx,%r9,8)
vmovupd	%ymm20, -128(%rdx,%r9,8)
cmpq	$96, %r9
je	LBB0_8
vpsubq	%ymm10, %ymm17, %ymm18
vpsubq	%ymm11, %ymm17, %ymm19
vpsubq	%ymm12, %ymm17, %ymm20
vpsubq	%ymm13, %ymm17, %ymm17
vcvtqq2pd	%ymm18, %ymm18
vcvtqq2pd	%ymm19, %ymm19
vcvtqq2pd	%ymm20, %ymm20
vcvtqq2pd	%ymm17, %ymm17
vmulpd	%ymm6, %ymm18, %ymm18
vmulpd	%ymm6, %ymm19, %ymm19
vmulpd	%ymm6, %ymm20, %ymm20
vmulpd	%ymm6, %ymm17, %ymm17
vdivpd	%ymm7, %ymm18, %ymm18
vdivpd	%ymm7, %ymm19, %ymm19
vdivpd	%ymm7, %ymm20, %ymm20
vdivpd	%ymm7, %ymm17, %ymm17
vmovupd	%ymm18, -96(%rcx,%r9,8)
vmovupd	%ymm19, -64(%rcx,%r9,8)
vmovupd	%ymm20, -32(%rcx,%r9,8)
vmovupd	%ymm17, (%rcx,%r9,8)
vmovupd	%ymm18, -96(%rdx,%r9,8)
vmovupd	%ymm19, -64(%rdx,%r9,8)
vmovupd	%ymm20, -32(%rdx,%r9,8)
vmovupd	%ymm17, (%rdx,%r9,8)
addq	$32, %r9
vpaddq	%ymm14, %ymm16, %ymm16
jmp	LBB0_6
