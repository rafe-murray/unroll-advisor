vpmullq	%ymm9, %ymm10, %ymm11
vpmovqd	%ymm11, %xmm11
vpmuludq	%xmm3, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm4, %xmm12
vpand	%xmm5, %xmm12, %xmm13
vpsrld	$7, %xmm12, %xmm12
vpaddq	%ymm0, %ymm10, %ymm14
vpslld	$5, %xmm12, %xmm12
vpmullq	%ymm9, %ymm14, %ymm14
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm3, %xmm14, %xmm15
vpaddd	%xmm12, %xmm13, %xmm12
vpsrlq	$32, %xmm14, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm4, %xmm15
vpand	%xmm5, %xmm15, %xmm13
vpsrld	$7, %xmm15, %xmm15
vpsubd	%xmm12, %xmm11, %xmm11
vpslld	$5, %xmm15, %xmm12
vpaddq	%ymm1, %ymm10, %ymm15
vpmullq	%ymm9, %ymm15, %ymm15
vpaddd	%xmm12, %xmm13, %xmm12
vpmovqd	%ymm15, %xmm13
vpmuludq	%xmm3, %xmm13, %xmm15
vpsrlq	$32, %xmm13, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm16
vcvtdq2pd	%xmm11, %ymm11
vpermt2d	%xmm16, %xmm4, %xmm15
vpandd	%xmm5, %xmm15, %xmm16
vpsrld	$7, %xmm15, %xmm15
vpslld	$5, %xmm15, %xmm15
vpaddd	%xmm15, %xmm16, %xmm15
vpsubd	%xmm12, %xmm14, %xmm12
vpaddq	%ymm2, %ymm10, %ymm14
vpmullq	%ymm9, %ymm14, %ymm14
vcvtdq2pd	%xmm12, %ymm12
vpsubd	%xmm15, %xmm13, %xmm13
vpmovqd	%ymm14, %xmm14
vpmuludq	%xmm3, %xmm14, %xmm15
vpsrlq	$32, %xmm14, %xmm16
vpmuludq	%xmm3, %xmm16, %xmm16
vdivpd	%ymm6, %ymm11, %ymm11
vpermt2d	%xmm16, %xmm4, %xmm15
vpandd	%xmm5, %xmm15, %xmm16
vpsrld	$7, %xmm15, %xmm15
vpslld	$5, %xmm15, %xmm15
vmovupd	%ymm11, -96(%rax,%rdx,8)
vpaddd	%xmm15, %xmm16, %xmm11
vdivpd	%ymm6, %ymm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vmovupd	%ymm12, -64(%rax,%rdx,8)
vdivpd	%ymm6, %ymm13, %ymm12
vpsubd	%xmm11, %xmm14, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vmovupd	%ymm12, -32(%rax,%rdx,8)
vdivpd	%ymm6, %ymm11, %ymm11
vmovupd	%ymm11, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm7, %ymm10, %ymm10
cmpq	$160, %rdx
jne	LBB1_8
