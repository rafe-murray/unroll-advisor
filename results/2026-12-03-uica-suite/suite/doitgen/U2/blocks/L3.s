vpmullq	%ymm7, %ymm8, %ymm9
vpmovqd	%ymm9, %xmm9
vpmuludq	%xmm1, %xmm9, %xmm10
vpsrlq	$32, %xmm9, %xmm11
vpmuludq	%xmm1, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm2, %xmm10
vpand	%xmm3, %xmm10, %xmm11
vpsrld	$7, %xmm10, %xmm10
vpslld	$5, %xmm10, %xmm10
vpaddq	%ymm0, %ymm8, %ymm12
vpmullq	%ymm7, %ymm12, %ymm12
vpaddd	%xmm10, %xmm11, %xmm10
vpmovqd	%ymm12, %xmm11
vpmuludq	%xmm1, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm1, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm2, %xmm12
vpsubd	%xmm10, %xmm9, %xmm9
vpand	%xmm3, %xmm12, %xmm10
vpsrld	$7, %xmm12, %xmm12
vpslld	$5, %xmm12, %xmm12
vpaddd	%xmm12, %xmm10, %xmm10
vcvtdq2pd	%xmm9, %ymm9
vdivpd	%ymm4, %ymm9, %ymm9
vpsubd	%xmm10, %xmm11, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vmovupd	%ymm9, -32(%rax,%rdx,8)
vdivpd	%ymm4, %ymm10, %ymm9
vmovupd	%ymm9, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm5, %ymm8, %ymm8
cmpq	$160, %rdx
jne	LBB1_8
