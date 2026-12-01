vpsubq	%ymm16, %ymm15, %ymm17
vpmovqd	%ymm17, %xmm17
vpaddd	%xmm17, %xmm17, %xmm17
vpaddd	%xmm2, %xmm17, %xmm17
vcvtdq2pd	%xmm17, %ymm17
vdivpd	%ymm3, %ymm17, %ymm17
vmovupd	%ymm17, (%r10,%r11,8)
addq	$4, %r11
vpaddq	%ymm6, %ymm16, %ymm16
cmpq	%r11, %rbx
jne	LBB0_15
