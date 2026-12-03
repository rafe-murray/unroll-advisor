vpaddq	%ymm3, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm14
vpsrld	$5, %xmm14, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, -96(%rax,%rdx,8)
vpaddq	%ymm7, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm14
vpsrld	$5, %xmm14, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vpaddq	%ymm8, %ymm11, %ymm13
vpmullq	%ymm10, %ymm13, %ymm13
vmovupd	%ymm12, -64(%rax,%rdx,8)
vpmovqd	%ymm13, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm14
vpsrld	$5, %xmm14, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, -32(%rax,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_13
vpaddq	%ymm9, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsrld	$2, %xmm12, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm13
vpmuludq	%xmm4, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm14
vpsrld	$5, %xmm14, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm11, %ymm11
jmp	LBB0_11
