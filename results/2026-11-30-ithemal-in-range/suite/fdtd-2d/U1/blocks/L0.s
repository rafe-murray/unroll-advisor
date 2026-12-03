vpaddd	%xmm1, %xmm0, %xmm5
vpaddd	%xmm2, %xmm0, %xmm6
vpaddd	%xmm3, %xmm0, %xmm7
vcvtdq2pd	%xmm0, %ymm8
vcvtdq2pd	%xmm5, %ymm5
vcvtdq2pd	%xmm6, %ymm6
vcvtdq2pd	%xmm7, %ymm7
vmovups	%ymm8, -96(%rax,%rcx,8)
vmovups	%ymm5, -64(%rax,%rcx,8)
vmovups	%ymm6, -32(%rax,%rcx,8)
vmovdqu	%ymm7, (%rax,%rcx,8)
vpaddd	%xmm4, %xmm0, %xmm0
addq	$16, %rcx
cmpq	$508, %rcx
jne	LBB0_1
