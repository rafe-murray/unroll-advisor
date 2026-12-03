vpmullq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -224(%rax,%rdx,8)
vpaddq	%ymm23, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -192(%rax,%rdx,8)
vpaddq	%ymm4, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vpaddq	%ymm5, %ymm13, %ymm15
vpmullq	%ymm12, %ymm15, %ymm15
vmovupd	%ymm14, -160(%rax,%rdx,8)
vpmovqd	%ymm15, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -128(%rax,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_12
vpaddq	%ymm6, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -96(%rax,%rdx,8)
vpaddq	%ymm7, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -64(%rax,%rdx,8)
vpaddq	%ymm8, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rax,%rdx,8)
vpaddq	%ymm9, %ymm13, %ymm14
vpmullq	%ymm12, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpaddd	%xmm11, %xmm14, %xmm14
vpmuludq	%xmm0, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm0, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm1, %xmm15
vpsrld	$7, %xmm15, %xmm15
vpmulld	%xmm2, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm14, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm24, %ymm13, %ymm13
jmp	LBB0_7
