vpaddq	%ymm1, %ymm19, %ymm20
vpaddq	%ymm2, %ymm19, %ymm21
vpaddq	%ymm3, %ymm19, %ymm22
vpmullq	%ymm18, %ymm19, %ymm23
vpmullq	%ymm18, %ymm20, %ymm20
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm20, %ymm20
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vmovupd	%ymm23, -480(%rax,%rdx,8)
vmovupd	%ymm20, -448(%rax,%rdx,8)
vmovupd	%ymm21, -416(%rax,%rdx,8)
vmovupd	%ymm22, -384(%rax,%rdx,8)
vpaddq	%ymm5, %ymm19, %ymm20
vpaddq	%ymm6, %ymm19, %ymm21
vpaddq	%ymm7, %ymm19, %ymm22
vpmullq	%ymm18, %ymm20, %ymm20
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpaddq	%ymm8, %ymm19, %ymm23
vpmullq	%ymm18, %ymm23, %ymm23
vcvtuqq2pd	%ymm20, %ymm20
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vmovupd	%ymm20, -352(%rax,%rdx,8)
vmovupd	%ymm21, -320(%rax,%rdx,8)
vmovupd	%ymm22, -288(%rax,%rdx,8)
vmovupd	%ymm23, -256(%rax,%rdx,8)
vpaddq	%ymm9, %ymm19, %ymm20
vpaddq	%ymm10, %ymm19, %ymm21
vpaddq	%ymm11, %ymm19, %ymm22
vpaddq	%ymm12, %ymm19, %ymm23
vpmullq	%ymm18, %ymm20, %ymm20
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vcvtuqq2pd	%ymm20, %ymm20
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vmovupd	%ymm20, -224(%rax,%rdx,8)
vmovupd	%ymm21, -192(%rax,%rdx,8)
vdivpd	%ymm4, %ymm23, %ymm20
vmovupd	%ymm22, -160(%rax,%rdx,8)
vmovupd	%ymm20, -128(%rax,%rdx,8)
cmpq	$1152, %rdx
je	LBB0_4
vpaddq	%ymm13, %ymm19, %ymm20
vpaddq	%ymm14, %ymm19, %ymm21
vpaddq	%ymm15, %ymm19, %ymm22
vpaddq	%ymm16, %ymm19, %ymm23
vpmullq	%ymm18, %ymm20, %ymm20
vpmullq	%ymm18, %ymm21, %ymm21
vpmullq	%ymm18, %ymm22, %ymm22
vpmullq	%ymm18, %ymm23, %ymm23
vcvtuqq2pd	%ymm20, %ymm20
vcvtuqq2pd	%ymm21, %ymm21
vcvtuqq2pd	%ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vdivpd	%ymm4, %ymm20, %ymm20
vdivpd	%ymm4, %ymm21, %ymm21
vdivpd	%ymm4, %ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vmovupd	%ymm20, -96(%rax,%rdx,8)
vmovupd	%ymm21, -64(%rax,%rdx,8)
vmovupd	%ymm22, -32(%rax,%rdx,8)
vmovupd	%ymm23, (%rax,%rdx,8)
addq	$64, %rdx
vpaddq	%ymm17, %ymm19, %ymm19
jmp	LBB0_2
