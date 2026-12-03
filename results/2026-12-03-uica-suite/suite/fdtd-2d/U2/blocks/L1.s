vpsubq	%ymm10, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vpaddq	%ymm4, %ymm13, %ymm15
vpmullq	%ymm12, %ymm15, %ymm15
vmovupd	%ymm14, -32(%rcx,%rax,8)
vcvtuqq2pd	%ymm15, %ymm14
vdivpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rdx,%rax,8)
vpaddq	%ymm6, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rsi,%rax,8)
vpaddq	%ymm7, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vpaddq	%ymm8, %ymm13, %ymm15
vpmullq	%ymm12, %ymm15, %ymm15
vmovupd	%ymm14, (%rcx,%rax,8)
vcvtuqq2pd	%ymm15, %ymm14
vdivpd	%ymm5, %ymm14, %ymm14
vmovupd	%ymm14, (%rdx,%rax,8)
vpaddq	%ymm9, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, (%rsi,%rax,8)
addq	$8, %rax
vpaddq	%ymm11, %ymm13, %ymm13
cmpq	$1200, %rax
jne	LBB0_8
