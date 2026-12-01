vpaddq	%ymm7, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm2, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm2, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm3, %xmm11
vpsrld	$11, %xmm11, %xmm11
vpmulld	%xmm4, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm5, %ymm10, %ymm10
vmovupd	%ymm10, -32(%rax,%rdx,8)
cmpq	$2096, %rdx
je	LBB0_7
vpaddq	%ymm8, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpmuludq	%xmm2, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm2, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm3, %xmm11
vpsrld	$11, %xmm11, %xmm11
vpmulld	%xmm4, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm5, %ymm10, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm6, %ymm9, %ymm9
jmp	LBB0_5
