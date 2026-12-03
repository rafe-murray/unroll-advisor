vpsubq	%ymm16, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vpaddq	%ymm4, %ymm19, %ymm21
vpmullq	%ymm18, %ymm21, %ymm21
vmovupd	%ymm20, -96(%rcx,%rax,8)
vcvtuqq2pd	%ymm21, %ymm20
vdivpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rdx,%rax,8)
vpaddq	%ymm6, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vmovupd	%ymm20, -96(%rsi,%rax,8)
vpaddq	%ymm7, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vpaddq	%ymm8, %ymm19, %ymm21
vpmullq	%ymm18, %ymm21, %ymm21
vmovupd	%ymm20, -64(%rcx,%rax,8)
vcvtuqq2pd	%ymm21, %ymm20
vdivpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rdx,%rax,8)
vpaddq	%ymm9, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vmovupd	%ymm20, -64(%rsi,%rax,8)
vpaddq	%ymm10, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vpaddq	%ymm11, %ymm19, %ymm21
vpmullq	%ymm18, %ymm21, %ymm21
vmovupd	%ymm20, -32(%rcx,%rax,8)
vcvtuqq2pd	%ymm21, %ymm20
vdivpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rdx,%rax,8)
vpaddq	%ymm12, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vmovupd	%ymm20, -32(%rsi,%rax,8)
vpaddq	%ymm13, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vpaddq	%ymm14, %ymm19, %ymm21
vpmullq	%ymm18, %ymm21, %ymm21
vmovupd	%ymm20, (%rcx,%rax,8)
vcvtuqq2pd	%ymm21, %ymm20
vdivpd	%ymm5, %ymm20, %ymm20
vmovupd	%ymm20, (%rdx,%rax,8)
vpaddq	%ymm15, %ymm19, %ymm20
vpmullq	%ymm18, %ymm20, %ymm20
vcvtuqq2pd	%ymm20, %ymm20
vdivpd	%ymm3, %ymm20, %ymm20
vmovupd	%ymm20, (%rsi,%rax,8)
addq	$16, %rax
vpaddq	%ymm17, %ymm19, %ymm19
cmpq	$1200, %rax
jne	LBB0_8
