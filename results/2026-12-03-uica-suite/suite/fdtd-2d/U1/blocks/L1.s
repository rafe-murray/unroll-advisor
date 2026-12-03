vpsubq	%ymm7, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vcvtuqq2pd	%ymm11, %ymm11
vdivpd	%ymm3, %ymm11, %ymm11
vpaddq	%ymm4, %ymm10, %ymm12
vpmullq	%ymm9, %ymm12, %ymm12
vmovupd	%ymm11, (%r8,%r11,8)
vcvtuqq2pd	%ymm12, %ymm11
vdivpd	%ymm5, %ymm11, %ymm11
vmovupd	%ymm11, (%r9,%r11,8)
vpaddq	%ymm6, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vcvtuqq2pd	%ymm11, %ymm11
vdivpd	%ymm3, %ymm11, %ymm11
vmovupd	%ymm11, (%r10,%r11,8)
addq	$4, %r11
vpaddq	%ymm8, %ymm10, %ymm10
cmpq	$1200, %r11
jne	LBB0_7
