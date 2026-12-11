vpaddq	%ymm1, %ymm20, %ymm21
vpaddq	%ymm2, %ymm20, %ymm22
vpaddq	%ymm3, %ymm20, %ymm23
vpmullq	%ymm18, %ymm20, %ymm24
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vaddpd	%ymm19, %ymm24, %ymm24
vaddpd	%ymm19, %ymm21, %ymm21
vaddpd	%ymm19, %ymm22, %ymm22
vmovupd	%ymm24, -480(%rax,%rdx,8)
vmovupd	%ymm21, -448(%rax,%rdx,8)
vaddpd	%ymm19, %ymm23, %ymm21
vmovupd	%ymm22, -416(%rax,%rdx,8)
vmovupd	%ymm21, -384(%rax,%rdx,8)
vpaddq	%ymm5, %ymm20, %ymm21
vpaddq	%ymm6, %ymm20, %ymm22
vpaddq	%ymm7, %ymm20, %ymm23
vpaddq	%ymm8, %ymm20, %ymm24
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vpmullq	%ymm18, %ymm24, %ymm24
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vaddpd	%ymm19, %ymm21, %ymm21
vaddpd	%ymm19, %ymm22, %ymm22
vaddpd	%ymm19, %ymm23, %ymm23
vmovupd	%ymm21, -352(%rax,%rdx,8)
vmovupd	%ymm22, -320(%rax,%rdx,8)
vaddpd	%ymm19, %ymm24, %ymm21
vmovupd	%ymm23, -288(%rax,%rdx,8)
vmovupd	%ymm21, -256(%rax,%rdx,8)
vpaddq	%ymm9, %ymm20, %ymm21
vpaddq	%ymm10, %ymm20, %ymm22
vpaddq	%ymm11, %ymm20, %ymm23
vpaddq	%ymm12, %ymm20, %ymm24
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vpmullq	%ymm18, %ymm24, %ymm24
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vaddpd	%ymm19, %ymm21, %ymm21
vaddpd	%ymm19, %ymm22, %ymm22
vaddpd	%ymm19, %ymm23, %ymm23
vmovupd	%ymm21, -224(%rax,%rdx,8)
vmovupd	%ymm22, -192(%rax,%rdx,8)
vaddpd	%ymm19, %ymm24, %ymm21
vmovupd	%ymm23, -160(%rax,%rdx,8)
vmovupd	%ymm21, -128(%rax,%rdx,8)
cmpq	$1152, %rdx
je	LBB0_4
vpaddq	%ymm13, %ymm20, %ymm21
vpaddq	%ymm14, %ymm20, %ymm22
vpaddq	%ymm15, %ymm20, %ymm23
vpaddq	%ymm16, %ymm20, %ymm24
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vpmullq	%ymm18, %ymm24, %ymm24
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vaddpd	%ymm19, %ymm21, %ymm21
vaddpd	%ymm19, %ymm22, %ymm22
vaddpd	%ymm19, %ymm23, %ymm23
vaddpd	%ymm19, %ymm24, %ymm24
vmovupd	%ymm21, -96(%rax,%rdx,8)
vmovupd	%ymm22, -64(%rax,%rdx,8)
vmovupd	%ymm23, -32(%rax,%rdx,8)
vmovupd	%ymm24, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm17, %ymm20, %ymm20
jmp	LBB0_2
