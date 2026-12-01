vpsubq	%ymm15, %ymm14, %ymm16
vpmovqd	%ymm16, %xmm16
vpsubd	%xmm6, %xmm16, %xmm17
vpsubd	%xmm7, %xmm16, %xmm18
vpsubd	%xmm8, %xmm16, %xmm19
vpaddd	%xmm16, %xmm16, %xmm20
vpaddd	%xmm17, %xmm17, %xmm17
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm19, %xmm19, %xmm19
vpaddd	%xmm2, %xmm20, %xmm20
vpaddd	%xmm2, %xmm17, %xmm17
vpaddd	%xmm2, %xmm18, %xmm18
vpaddd	%xmm2, %xmm19, %xmm19
vcvtdq2pd	%xmm20, %ymm20
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vdivpd	%ymm3, %ymm20, %ymm20
vdivpd	%ymm3, %ymm17, %ymm17
vdivpd	%ymm3, %ymm18, %ymm18
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm20, -224(%rax,%r10,8)
vmovupd	%ymm17, -192(%rax,%r10,8)
vmovupd	%ymm18, -160(%rax,%r10,8)
vmovupd	%ymm19, -128(%rax,%r10,8)
vpsubd	%xmm9, %xmm16, %xmm17
vpsubd	%xmm10, %xmm16, %xmm18
vpsubd	%xmm11, %xmm16, %xmm19
vpsubd	%xmm12, %xmm16, %xmm16
vpaddd	%xmm17, %xmm17, %xmm17
vpaddd	%xmm18, %xmm18, %xmm18
vpaddd	%xmm19, %xmm19, %xmm19
vpaddd	%xmm16, %xmm16, %xmm16
vpaddd	%xmm2, %xmm17, %xmm17
vpaddd	%xmm2, %xmm18, %xmm18
vpaddd	%xmm2, %xmm19, %xmm19
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vpaddd	%xmm2, %xmm16, %xmm16
vcvtdq2pd	%xmm16, %ymm16
vdivpd	%ymm3, %ymm17, %ymm17
vdivpd	%ymm3, %ymm18, %ymm18
vdivpd	%ymm3, %ymm19, %ymm19
vmovupd	%ymm17, -96(%rax,%r10,8)
vmovupd	%ymm18, -64(%rax,%r10,8)
vmovupd	%ymm19, -32(%rax,%r10,8)
vdivpd	%ymm3, %ymm16, %ymm16
vmovupd	%ymm16, (%rax,%r10,8)
addq	$32, %r10
vpaddq	%ymm13, %ymm15, %ymm15
addq	$-2, %rdx
jne	LBB0_8
