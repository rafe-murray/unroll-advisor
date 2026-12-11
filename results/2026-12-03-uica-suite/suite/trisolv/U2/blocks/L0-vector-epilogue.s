vpsubq	%ymm15, %ymm14, %ymm16
vpmovqd	%ymm16, %xmm16
vpaddd	%xmm16, %xmm16, %xmm16
vpaddd	%xmm2, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm3, %ymm16, %ymm16
vmovupd	%ymm16, (%r9,%r10,8)
addq	$4, %r10
vpaddq	%ymm4, %ymm15, %ymm15
cmpq	%r10, %r11
jne	LBB0_14
