vpaddq	%ymm10, %ymm11, %ymm12
vpmovqd	%ymm12, %xmm12
vpmuludq	%xmm7, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm7, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm2, %xmm13
vpsrld	$6, %xmm13, %xmm13
vpmulld	%xmm8, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm9, %ymm12, %ymm12
vmovupd	%ymm12, (%rdi,%r11,8)
addq	$4, %r11
vpaddq	%ymm5, %ymm11, %ymm11
cmpq	%r11, %r10
jne	LBB0_5
