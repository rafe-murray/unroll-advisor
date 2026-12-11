vpaddq	%ymm1, %ymm11, %ymm12
vpaddq	%ymm2, %ymm11, %ymm13
vpaddq	%ymm3, %ymm11, %ymm14
vpmullq	%ymm10, %ymm11, %ymm15
vpmullq	%ymm10, %ymm12, %ymm12
vpmullq	%ymm10, %ymm13, %ymm13
vpmullq	%ymm10, %ymm14, %ymm14
vcvtuqq2pd	%ymm15, %ymm15
vcvtuqq2pd	%ymm12, %ymm12
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm15, %ymm15
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm13, %ymm13
vmovupd	%ymm15, -224(%rax,%rdx,8)
vmovupd	%ymm12, -192(%rax,%rdx,8)
vdivpd	%ymm4, %ymm14, %ymm12
vmovupd	%ymm13, -160(%rax,%rdx,8)
vmovupd	%ymm12, -128(%rax,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_4
vpaddq	%ymm5, %ymm11, %ymm12
vpaddq	%ymm6, %ymm11, %ymm13
vpaddq	%ymm7, %ymm11, %ymm14
vpaddq	%ymm8, %ymm11, %ymm15
vpmullq	%ymm10, %ymm12, %ymm12
vpmullq	%ymm10, %ymm13, %ymm13
vpmullq	%ymm10, %ymm14, %ymm14
vpmullq	%ymm10, %ymm15, %ymm15
vcvtuqq2pd	%ymm12, %ymm12
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vcvtuqq2pd	%ymm15, %ymm15
vdivpd	%ymm4, %ymm12, %ymm12
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vdivpd	%ymm4, %ymm15, %ymm15
vmovupd	%ymm12, -96(%rax,%rdx,8)
vmovupd	%ymm13, -64(%rax,%rdx,8)
vmovupd	%ymm14, -32(%rax,%rdx,8)
vmovupd	%ymm15, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm9, %ymm11, %ymm11
jmp	LBB0_2
