vpaddd	%xmm1, %xmm0, %xmm9
vpaddd	%xmm2, %xmm0, %xmm10
vpaddd	%xmm3, %xmm0, %xmm11
vcvtdq2pd	%xmm0, %ymm12
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vmovups	%ymm12, -224(%rax,%rcx,8)
vmovups	%ymm9, -192(%rax,%rcx,8)
vmovups	%ymm10, -160(%rax,%rcx,8)
vmovups	%ymm11, -128(%rax,%rcx,8)
cmpq	$508, %rcx
je	LBB0_3
vpaddd	%xmm4, %xmm0, %xmm9
vpaddd	%xmm5, %xmm0, %xmm10
vpaddd	%xmm6, %xmm0, %xmm11
vpaddd	%xmm7, %xmm0, %xmm12
vcvtdq2pd	%xmm9, %ymm9
vcvtdq2pd	%xmm10, %ymm10
vcvtdq2pd	%xmm11, %ymm11
vcvtdq2pd	%xmm12, %ymm12
vmovups	%ymm9, -96(%rax,%rcx,8)
vmovdqu	%ymm10, -64(%rax,%rcx,8)
vmovups	%ymm11, -32(%rax,%rcx,8)
vmovdqu	%ymm12, (%rax,%rcx,8)
vpaddd	%xmm0, %xmm8, %xmm0
addq	$32, %rcx
jmp	LBB0_1
