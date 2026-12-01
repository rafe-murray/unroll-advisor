vpaddq	%ymm0, %ymm1, %ymm3
vpmovqd	%ymm3, %xmm3
vpmuludq	%xmm3, %xmm13, %xmm4
vpsrlq	$32, %xmm3, %xmm5
vpmuludq	%xmm5, %xmm13, %xmm5
vpermt2d	%xmm5, %xmm14, %xmm4
vpsrld	$5, %xmm4, %xmm4
vpmulld	%xmm15, %xmm4, %xmm4
vpaddq	%ymm2, %ymm1, %ymm5
vpmovqd	%ymm5, %xmm5
vpmuludq	%xmm5, %xmm13, %xmm6
vpsrlq	$32, %xmm5, %xmm7
vpmuludq	%xmm7, %xmm13, %xmm7
vpsubd	%xmm4, %xmm3, %xmm3
vpermt2d	%xmm7, %xmm14, %xmm6
vpsrld	$5, %xmm6, %xmm4
vpmulld	%xmm15, %xmm4, %xmm4
vcvtdq2pd	%xmm3, %ymm3
vdivpd	%ymm16, %ymm3, %ymm3
vpsubd	%xmm4, %xmm5, %xmm4
vcvtdq2pd	%xmm4, %ymm4
vmovupd	%ymm3, -32(%r13,%rax,8)
vdivpd	%ymm16, %ymm4, %ymm3
vmovupd	%ymm3, (%r13,%rax,8)
addq	$8, %rax
vpaddq	%ymm17, %ymm1, %ymm1
addq	$-2, %rdx
jne	LBB0_14
