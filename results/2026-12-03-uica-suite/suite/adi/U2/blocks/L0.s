vpsubq	%ymm13, %ymm12, %ymm14
vpsubq	%ymm1, %ymm14, %ymm15
vpsubq	%ymm2, %ymm14, %ymm16
vpsubq	%ymm3, %ymm14, %ymm17
vcvtuqq2pd	%ymm14, %ymm18
vcvtuqq2pd	%ymm15, %ymm15
vcvtuqq2pd	%ymm16, %ymm16
vcvtuqq2pd	%ymm17, %ymm17
vdivpd	%ymm4, %ymm18, %ymm18
vdivpd	%ymm4, %ymm15, %ymm15
vdivpd	%ymm4, %ymm16, %ymm16
vdivpd	%ymm4, %ymm17, %ymm17
vmovupd	%ymm18, -224(%rax,%rdi,8)
vmovupd	%ymm15, -192(%rax,%rdi,8)
vmovupd	%ymm16, -160(%rax,%rdi,8)
vmovupd	%ymm17, -128(%rax,%rdi,8)
vpsubq	%ymm5, %ymm14, %ymm15
vpsubq	%ymm6, %ymm14, %ymm16
vpsubq	%ymm7, %ymm14, %ymm17
vpsubq	%ymm8, %ymm14, %ymm14
vcvtuqq2pd	%ymm15, %ymm15
vcvtuqq2pd	%ymm16, %ymm16
vcvtuqq2pd	%ymm17, %ymm17
vcvtuqq2pd	%ymm14, %ymm14
vdivpd	%ymm4, %ymm15, %ymm15
vdivpd	%ymm4, %ymm16, %ymm16
vdivpd	%ymm4, %ymm17, %ymm17
vmovupd	%ymm15, -96(%rax,%rdi,8)
vmovupd	%ymm16, -64(%rax,%rdi,8)
vmovupd	%ymm17, -32(%rax,%rdi,8)
vdivpd	%ymm4, %ymm14, %ymm14
vmovupd	%ymm14, (%rax,%rdi,8)
addq	$32, %rdi
vpaddq	%ymm9, %ymm13, %ymm13
cmpq	$992, %rdi
jne	LBB0_2
