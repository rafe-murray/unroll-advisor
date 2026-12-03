vpsubq	%ymm2, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$11, %xmm14, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm13, %ymm13
vmovupd	%ymm13, -96(%rax,%rdx,8)
vpaddq	%ymm7, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$11, %xmm14, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm13, %ymm13
vmovupd	%ymm13, -64(%rax,%rdx,8)
vpaddq	%ymm8, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$11, %xmm14, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm13, %ymm13
vmovupd	%ymm13, -32(%rax,%rdx,8)
cmpq	$1888, %rdx
je	LBB0_7
vpaddq	%ymm9, %ymm12, %ymm13
vpmullq	%ymm11, %ymm13, %ymm13
vpmovqd	%ymm13, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm14
vpsrlq	$32, %xmm13, %xmm15
vpmuludq	%xmm3, %xmm15, %xmm15
vpermt2d	%xmm15, %xmm4, %xmm14
vpsrld	$11, %xmm14, %xmm14
vpmulld	%xmm5, %xmm14, %xmm14
vpsubd	%xmm14, %xmm13, %xmm13
vcvtdq2pd	%xmm13, %ymm13
vdivpd	%ymm6, %ymm13, %ymm13
vmovupd	%ymm13, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm10, %ymm12, %ymm12
jmp	LBB0_5
