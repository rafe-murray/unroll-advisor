vpsubq	%ymm11, %ymm10, %ymm12
vpmovqd	%ymm12, %xmm12
vpaddd	%xmm12, %xmm12, %xmm12
vpaddd	%xmm2, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm3, %ymm12, %ymm12
vmovupd	%ymm12, (%r8,%r10,8)
addq	$4, %r10
vpaddq	%ymm4, %ymm11, %ymm11
cmpq	%r10, %r11
jne	LBB0_10
