vpsubq	%ymm24, %ymm23, %ymm25
vpmovqd	%ymm25, %xmm25
vpaddd	%xmm25, %xmm25, %xmm25
vpaddd	%xmm2, %xmm25, %xmm25
vcvtdq2pd	%xmm25, %ymm25
vdivpd	%ymm3, %ymm25, %ymm25
vmovupd	%ymm25, (%r10,%r11,8)
addq	$4, %r11
vpaddq	%ymm4, %ymm24, %ymm24
cmpq	%r11, %rbx
jne	LBB0_15
