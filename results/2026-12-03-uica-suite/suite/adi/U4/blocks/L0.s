vpsubq	%ymm21, %ymm20, %ymm22
vpsubq	%ymm1, %ymm22, %ymm23
vpsubq	%ymm2, %ymm22, %ymm24
vpsubq	%ymm3, %ymm22, %ymm25
vcvtuqq2pd	%ymm22, %ymm26
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vcvtuqq2pd	%ymm25, %ymm25
vdivpd	%ymm4, %ymm26, %ymm26
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vmovupd	%ymm26, -480(%rax,%rdi,8)
vmovupd	%ymm23, -448(%rax,%rdi,8)
vmovupd	%ymm24, -416(%rax,%rdi,8)
vdivpd	%ymm4, %ymm25, %ymm23
vmovupd	%ymm23, -384(%rax,%rdi,8)
vpsubq	%ymm5, %ymm22, %ymm23
vpsubq	%ymm6, %ymm22, %ymm24
vpsubq	%ymm7, %ymm22, %ymm25
vpsubq	%ymm8, %ymm22, %ymm26
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vcvtuqq2pd	%ymm25, %ymm25
vcvtuqq2pd	%ymm26, %ymm26
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vdivpd	%ymm4, %ymm25, %ymm25
vmovupd	%ymm23, -352(%rax,%rdi,8)
vmovupd	%ymm24, -320(%rax,%rdi,8)
vdivpd	%ymm4, %ymm26, %ymm23
vmovupd	%ymm25, -288(%rax,%rdi,8)
vmovupd	%ymm23, -256(%rax,%rdi,8)
cmpq	$960, %rdi
je	LBB0_4
vpsubq	%ymm11, %ymm22, %ymm23
vpsubq	%ymm12, %ymm22, %ymm24
vpsubq	%ymm13, %ymm22, %ymm25
vpsubq	%ymm14, %ymm22, %ymm26
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vcvtuqq2pd	%ymm25, %ymm25
vcvtuqq2pd	%ymm26, %ymm26
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vdivpd	%ymm4, %ymm25, %ymm25
vdivpd	%ymm4, %ymm26, %ymm26
vmovupd	%ymm23, -224(%rax,%rdi,8)
vmovupd	%ymm24, -192(%rax,%rdi,8)
vmovupd	%ymm25, -160(%rax,%rdi,8)
vmovupd	%ymm26, -128(%rax,%rdi,8)
vpsubq	%ymm15, %ymm22, %ymm23
vpsubq	%ymm16, %ymm22, %ymm24
vpsubq	%ymm17, %ymm22, %ymm25
vpsubq	%ymm18, %ymm22, %ymm22
vcvtuqq2pd	%ymm23, %ymm23
vcvtuqq2pd	%ymm24, %ymm24
vcvtuqq2pd	%ymm25, %ymm25
vcvtuqq2pd	%ymm22, %ymm22
vdivpd	%ymm4, %ymm23, %ymm23
vdivpd	%ymm4, %ymm24, %ymm24
vdivpd	%ymm4, %ymm25, %ymm25
vdivpd	%ymm4, %ymm22, %ymm22
vmovupd	%ymm23, -96(%rax,%rdi,8)
vmovupd	%ymm24, -64(%rax,%rdi,8)
vmovupd	%ymm25, -32(%rax,%rdi,8)
vmovupd	%ymm22, (%rax,%rdi,8)
addq	$64, %rdi
vpaddq	%ymm19, %ymm21, %ymm21
jmp	LBB0_2
