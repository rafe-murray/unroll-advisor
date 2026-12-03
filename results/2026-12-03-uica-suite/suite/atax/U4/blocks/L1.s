vpaddq	%ymm9, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm15
vpsrld	$11, %xmm15, %xmm15
vpmulld	%xmm6, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, -96(%rax,%rdx,8)
cmpq	$2096, %rdx
je	LBB0_7
vpaddq	%ymm10, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm15
vpsrld	$11, %xmm15, %xmm15
vpmulld	%xmm6, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, -64(%rax,%rdx,8)
vpaddq	%ymm11, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm15
vpsrld	$11, %xmm15, %xmm15
vpmulld	%xmm6, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, -32(%rax,%rdx,8)
vpaddq	%ymm12, %ymm13, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm4, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm4, %xmm16, %xmm16
vpermt2d	%xmm16, %xmm5, %xmm15
vpsrld	$11, %xmm15, %xmm15
vpmulld	%xmm6, %xmm15, %xmm15
vpsubd	%xmm15, %xmm14, %xmm14
vcvtdq2pd	%xmm14, %ymm14
vdivpd	%ymm7, %ymm14, %ymm14
vmovupd	%ymm14, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm8, %ymm13, %ymm13
jmp	LBB0_5
