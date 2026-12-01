vpaddq	%ymm1, %ymm7, %ymm8
vpaddq	%ymm2, %ymm7, %ymm9
vpmullq	%ymm6, %ymm7, %ymm10
vpmullq	%ymm6, %ymm8, %ymm8
vpmullq	%ymm6, %ymm9, %ymm9
vpaddq	%ymm3, %ymm7, %ymm11
vpmullq	%ymm6, %ymm11, %ymm11
vcvtuqq2pd	%ymm10, %ymm10
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vcvtuqq2pd	%ymm11, %ymm11
vdivpd	%ymm4, %ymm10, %ymm10
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm10, -96(%rax,%rdx,8)
vmovupd	%ymm8, -64(%rax,%rdx,8)
vmovupd	%ymm9, -32(%rax,%rdx,8)
vdivpd	%ymm4, %ymm11, %ymm8
vmovupd	%ymm8, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm5, %ymm7, %ymm7
cmpq	$1200, %rdx
jne	LBB0_2
