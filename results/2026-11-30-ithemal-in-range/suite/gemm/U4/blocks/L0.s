vpmullq	%ymm10, %ymm11, %ymm12
vpmovqd	%ymm12, %xmm12
vpsubd	%xmm3, %xmm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm0, %xmm13
vpsrld	$6, %xmm13, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, -96(%rax,%rdx,8)
vpaddq	%ymm7, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsubd	%xmm3, %xmm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm0, %xmm13
vpsrld	$6, %xmm13, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vpaddq	%ymm8, %ymm11, %ymm13
vpmullq	%ymm10, %ymm13, %ymm13
vmovupd	%ymm12, -64(%rax,%rdx,8)
vpmovqd	%ymm13, %xmm12
vpsubd	%xmm3, %xmm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm0, %xmm13
vpsrld	$6, %xmm13, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, -32(%rax,%rdx,8)
cmpq	$1088, %rdx
je	LBB0_4
vpaddq	%ymm9, %ymm11, %ymm12
vpmullq	%ymm10, %ymm12, %ymm12
vpmovqd	%ymm12, %xmm12
vpsubd	%xmm3, %xmm12, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm13
vpsrlq	$32, %xmm12, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm14
vpermt2d	%xmm14, %xmm0, %xmm13
vpsrld	$6, %xmm13, %xmm13
vpmulld	%xmm5, %xmm13, %xmm13
vpsubd	%xmm13, %xmm12, %xmm12
vcvtdq2pd	%xmm12, %ymm12
vdivpd	%ymm6, %ymm12, %ymm12
vmovupd	%ymm12, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm1, %ymm11, %ymm11
jmp	LBB0_2
