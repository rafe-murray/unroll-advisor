vpaddq	%ymm4, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vpmovqd	%ymm11, %xmm11
vpaddd	%xmm2, %xmm11, %xmm11
vpmuludq	%xmm5, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm12
vpsrld	$6, %xmm12, %xmm12
vpmulld	%xmm6, %xmm12, %xmm12
vpsubd	%xmm12, %xmm11, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm7, %ymm11, %ymm11
vmovupd	%ymm11, -32(%rax,%rdx,8)
cmpq	$1096, %rdx
je	LBB0_17
vpaddq	%ymm8, %ymm10, %ymm11
vpmullq	%ymm9, %ymm11, %ymm11
vpmovqd	%ymm11, %xmm11
vpaddd	%xmm2, %xmm11, %xmm11
vpmuludq	%xmm5, %xmm11, %xmm12
vpsrlq	$32, %xmm11, %xmm13
vpmuludq	%xmm5, %xmm13, %xmm13
vpermt2d	%xmm13, %xmm0, %xmm12
vpsrld	$6, %xmm12, %xmm12
vpmulld	%xmm6, %xmm12, %xmm12
vpsubd	%xmm12, %xmm11, %xmm11
vcvtdq2pd	%xmm11, %ymm11
vdivpd	%ymm7, %ymm11, %ymm11
vmovupd	%ymm11, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm10, %ymm10
jmp	LBB0_15
