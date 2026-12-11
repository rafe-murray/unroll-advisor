vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -224(%rax,%rdx,8)
vpaddq	%ymm17, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -192(%rax,%rdx,8)
vpaddq	%ymm1, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vpaddq	%ymm2, %ymm13, %ymm15
vpmullq	%ymm12, %ymm15, %ymm15
vmovupd	%ymm14, -160(%rax,%rdx,8)
vpmovqd	%ymm15, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -128(%rax,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_9
vpaddq	%ymm18, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -96(%rax,%rdx,8)
vpaddq	%ymm3, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -64(%rax,%rdx,8)
vpaddq	%ymm4, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rax,%rdx,8)
vpaddq	%ymm5, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm8, %xmm14, %xmm14
vpmuludq	%xmm9, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm9, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm0, %xmm15
vpsrld	$6, %xmm15, %xmm15
vpmulld	%xmm10, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm14, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm6, %ymm13, %ymm13
jmp	LBB0_7
