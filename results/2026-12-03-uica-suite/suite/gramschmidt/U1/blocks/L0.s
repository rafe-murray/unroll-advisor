vpmullq	%ymm11, %ymm12, %ymm13
vpmovqd	%ymm13, %xmm13
vpsrlq	$32, %xmm13, %xmm14
vpmuludq	%xmm4, %xmm13, %xmm15
vpmuludq	%xmm4, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm5, %xmm15
vpsrld	$6, %xmm15, %xmm14
vpmulld	%xmm6, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm7, %ymm13, %ymm13
vfmadd213pd	%ymm9, %ymm8, %ymm13
vmovupd	%ymm13, (%rsi,%r9,8)
vmovups	%ymm10, (%rdi,%r9,8)
addq	$4, %r9
vpaddq	LCPI0_7(%rip){1to4}, %ymm12, %ymm12
cmpq	$1200, %r9
jne	LBB0_5
