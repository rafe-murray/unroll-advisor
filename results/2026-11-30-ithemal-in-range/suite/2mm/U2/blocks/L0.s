vpmullq	%ymm8, %ymm9, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm3, %xmm10, %xmm10
vpmuludq	%xmm4, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$8, %xmm11, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm10, -32(%rax,%rdx,8)
cmpq	$1096, %rdx
je	LBB0_4
vpaddq	%ymm7, %ymm9, %ymm10
vpmullq	%ymm8, %ymm10, %ymm10
vpmovqd	%ymm10, %xmm10
vpsubd	%xmm3, %xmm10, %xmm10
vpmuludq	%xmm4, %xmm10, %xmm11
vpsrlq	$32, %xmm10, %xmm12
vpmuludq	%xmm4, %xmm12, %xmm12
vpermt2d	%xmm12, %xmm0, %xmm11
vpsrld	$8, %xmm11, %xmm11
vpmulld	%xmm5, %xmm11, %xmm11
vpsubd	%xmm11, %xmm10, %xmm10
vcvtdq2pd	%xmm10, %ymm10
vdivpd	%ymm6, %ymm10, %ymm10
vmovupd	%ymm10, (%rax,%rdx,8)
addq	$8, %rdx
vpaddq	%ymm1, %ymm9, %ymm9
jmp	LBB0_2
