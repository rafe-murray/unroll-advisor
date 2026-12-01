vpsubq	%ymm11, %ymm10, %ymm12
vpmovqd	%ymm12, %xmm12
vpsubd	%xmm6, %xmm12, %xmm13
vpsubd	%xmm7, %xmm12, %xmm14
vpsubd	%xmm8, %xmm12, %xmm15
vpaddd	%xmm12, %xmm12, %xmm12
vpaddd	%xmm13, %xmm13, %xmm13
vpaddd	%xmm14, %xmm14, %xmm14
vpaddd	%xmm15, %xmm15, %xmm15
vpaddd	%xmm2, %xmm12, %xmm12
vpaddd	%xmm2, %xmm13, %xmm13
vpaddd	%xmm2, %xmm14, %xmm14
vcvtdq2pd	%xmm12, %ymm12
vcvtdq2pd	%xmm13, %ymm13
vcvtdq2pd	%xmm14, %ymm14
vpaddd	%xmm2, %xmm15, %xmm15
vcvtdq2pd	%xmm15, %ymm15
vdivpd	%ymm3, %ymm12, %ymm12
vdivpd	%ymm3, %ymm13, %ymm13
vdivpd	%ymm3, %ymm14, %ymm14
vmovupd	%ymm12, -96(%rax,%r11,8)
vmovupd	%ymm13, -64(%rax,%r11,8)
vmovupd	%ymm14, -32(%rax,%r11,8)
vdivpd	%ymm3, %ymm15, %ymm12
vmovupd	%ymm12, (%rax,%r11,8)
addq	$16, %r11
vpaddq	%ymm9, %ymm11, %ymm11
cmpq	%r11, %r10
jne	LBB0_6
