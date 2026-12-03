vpmullq	%ymm8, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm4, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vpaddq	%ymm17, %ymm9, %ymm11
vpmullq	%ymm8, %ymm11, %ymm11
vmovupd	%ymm10, -96(%rax,%rdx,8)
vpmovqd	%ymm11, %xmm10
vpsubd	%xmm4, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vmovupd	%ymm10, -64(%rax,%rdx,8)
cmpq	$992, %rdx
je	LBB0_4
vpaddq	%ymm1, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm4, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vmovupd	%ymm10, -32(%rax,%rdx,8)
vpaddq	%ymm2, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm4, %xmm10, %xmm10
vpmuludq	%xmm5, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm5, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$7, %xmm11, %xmm11
vpmulld	%xmm6, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm7, %ymm10, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm18, %ymm9, %ymm9
jmp	LBB0_2
