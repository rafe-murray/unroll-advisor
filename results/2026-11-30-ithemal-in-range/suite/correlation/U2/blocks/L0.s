vpaddq	%ymm1, %ymm12, %ymm13
vpaddq	%ymm2, %ymm12, %ymm14
vpaddq	%ymm3, %ymm12, %ymm15
vpmullq	%ymm10, %ymm12, %ymm16
vpmullq	%ymm10, %ymm13, %ymm13
vpmullq	%ymm10, %ymm14, %ymm14
vpmullq	%ymm10, %ymm15, %ymm15
vcvtuqq2pd	%ymm16, %ymm16
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vcvtuqq2pd	%ymm15, %ymm15
vdivpd	%ymm4, %ymm16, %ymm16
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vdivpd	%ymm4, %ymm15, %ymm15
vaddpd	%ymm11, %ymm16, %ymm16
vaddpd	%ymm11, %ymm13, %ymm13
vaddpd	%ymm11, %ymm14, %ymm14
vmovupd	%ymm16, -224(%rax,%rdx,8)
vmovupd	%ymm13, -192(%rax,%rdx,8)
vaddpd	%ymm11, %ymm15, %ymm13
vmovupd	%ymm14, -160(%rax,%rdx,8)
vmovupd	%ymm13, -128(%rax,%rdx,8)
cmpq	$1184, %rdx
je	LBB0_4
vpaddq	%ymm5, %ymm12, %ymm13
vpaddq	%ymm6, %ymm12, %ymm14
vpaddq	%ymm7, %ymm12, %ymm15
vpaddq	%ymm8, %ymm12, %ymm16
vpmullq	%ymm10, %ymm13, %ymm13
vpmullq	%ymm10, %ymm14, %ymm14
vpmullq	%ymm10, %ymm15, %ymm15
vpmullq	%ymm10, %ymm16, %ymm16
vcvtuqq2pd	%ymm13, %ymm13
vcvtuqq2pd	%ymm14, %ymm14
vcvtuqq2pd	%ymm15, %ymm15
vcvtuqq2pd	%ymm16, %ymm16
vdivpd	%ymm4, %ymm13, %ymm13
vdivpd	%ymm4, %ymm14, %ymm14
vdivpd	%ymm4, %ymm15, %ymm15
vdivpd	%ymm4, %ymm16, %ymm16
vaddpd	%ymm11, %ymm13, %ymm13
vaddpd	%ymm11, %ymm14, %ymm14
vaddpd	%ymm11, %ymm15, %ymm15
vaddpd	%ymm11, %ymm16, %ymm16
vmovupd	%ymm13, -96(%rax,%rdx,8)
vmovupd	%ymm14, -64(%rax,%rdx,8)
vmovupd	%ymm15, -32(%rax,%rdx,8)
vmovupd	%ymm16, (%rax,%rdx,8)
addq	$32, %rdx
vpaddq	%ymm9, %ymm12, %ymm12
jmp	LBB0_2
