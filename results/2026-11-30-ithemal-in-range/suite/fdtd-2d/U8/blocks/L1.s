vpsubq	%ymm28, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -224(%rcx,%rax,8)
vpaddq	LCPI0_36(%rip){1to4}, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -224(%rdx,%rax,8)
vpaddq	%ymm6, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm7, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -224(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -192(%rcx,%rax,8)
vpaddq	%ymm8, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -192(%rdx,%rax,8)
vpaddq	%ymm9, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm10, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -192(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -160(%rcx,%rax,8)
vpaddq	%ymm11, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -160(%rdx,%rax,8)
vpaddq	%ymm12, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm13, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -160(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -128(%rcx,%rax,8)
vpaddq	%ymm14, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -128(%rdx,%rax,8)
vpaddq	%ymm15, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -128(%rsi,%rax,8)
cmpq	$1184, %rax
je	LBB0_7
vpaddq	%ymm16, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -96(%rcx,%rax,8)
vpaddq	%ymm17, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -96(%rdx,%rax,8)
vpaddq	%ymm18, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm19, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -96(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -64(%rcx,%rax,8)
vpaddq	%ymm20, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -64(%rdx,%rax,8)
vpaddq	%ymm21, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm22, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -64(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, -32(%rcx,%rax,8)
vpaddq	%ymm23, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, -32(%rdx,%rax,8)
vpaddq	%ymm24, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vpaddq	%ymm25, %ymm31, %ymm4
vpmullq	%ymm30, %ymm4, %ymm4
vmovupd	%ymm2, -32(%rsi,%rax,8)
vcvtuqq2pd	%ymm4, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, (%rcx,%rax,8)
vpaddq	%ymm26, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm5, %ymm2, %ymm2
vmovupd	%ymm2, (%rdx,%rax,8)
vpaddq	%ymm27, %ymm31, %ymm2
vpmullq	%ymm30, %ymm2, %ymm2
vcvtuqq2pd	%ymm2, %ymm2
vdivpd	%ymm3, %ymm2, %ymm2
vmovupd	%ymm2, (%rsi,%rax,8)
addq	$32, %rax
vpaddq	%ymm29, %ymm31, %ymm31
jmp	LBB0_16
