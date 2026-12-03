vpaddq	%ymm3, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsrld	$2, %xmm10, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm0, %xmm12
vpsrld	$5, %xmm12, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm10, -32(%rax,%rdx,8)
cmpq	$1096, %rdx
je	LBB0_13
vpaddq	%ymm7, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsrld	$2, %xmm10, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm11
vpmuludq	%xmm4, %xmm11, %xmm11
vpermt2d	%xmm11, %xmm0, %xmm12
vpsrld	$5, %xmm12, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm9, %ymm9
jmp	LBB0_11
