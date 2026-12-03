vpaddq	%ymm1, %ymm8, %ymm9
vpaddq	%ymm2, %ymm8, %ymm10
vpaddq	%ymm3, %ymm8, %ymm11
vpmullq	%ymm6, %ymm8, %ymm12
vpmullq	%ymm6, %ymm9, %ymm9
vpmullq	%ymm6, %ymm10, %ymm10
vpmullq	%ymm6, %ymm11, %ymm11
vcvtuqq2pd	%ymm12, %ymm12
vcvtuqq2pd	%ymm9, %ymm9
vcvtuqq2pd	%ymm10, %ymm10
vcvtuqq2pd	%ymm11, %ymm11
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm9, %ymm9
vdivpd	%ymm4, %ymm10, %ymm10
vdivpd	%ymm4, %ymm11, %ymm11
vaddpd	%ymm7, %ymm12, %ymm12
vaddpd	%ymm7, %ymm9, %ymm9
vaddpd	%ymm7, %ymm10, %ymm10
vmovupd	%ymm12, -96(%rax,%rdx,8)
vmovupd	%ymm9, -64(%rax,%rdx,8)
vmovupd	%ymm10, -32(%rax,%rdx,8)
vaddpd	%ymm7, %ymm11, %ymm9
vmovupd	%ymm9, (%rax,%rdx,8)
addq	$16, %rdx
vpaddq	%ymm5, %ymm8, %ymm8
cmpq	$1200, %rdx
jne	LBB0_2
