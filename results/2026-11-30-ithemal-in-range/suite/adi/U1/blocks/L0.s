vpsubq	%ymm9, %ymm8, %ymm10
vpsubq	%ymm1, %ymm10, %ymm11
vpsubq	%ymm2, %ymm10, %ymm12
vpsubq	%ymm3, %ymm10, %ymm13
vcvtuqq2pd	%ymm10, %ymm10
vcvtuqq2pd	%ymm11, %ymm11
vcvtuqq2pd	%ymm12, %ymm12
vcvtuqq2pd	%ymm13, %ymm13
vdivpd	%ymm4, %ymm10, %ymm10
vdivpd	%ymm4, %ymm11, %ymm11
vdivpd	%ymm4, %ymm12, %ymm12
vmovupd	%ymm10, -96(%rax,%rdi,8)
vmovupd	%ymm11, -64(%rax,%rdi,8)
vmovupd	%ymm12, -32(%rax,%rdi,8)
vdivpd	%ymm4, %ymm13, %ymm10
vmovupd	%ymm10, (%rax,%rdi,8)
addq	$16, %rdi
vpaddq	%ymm5, %ymm9, %ymm9
cmpq	$992, %rdi
jne	LBB0_2
