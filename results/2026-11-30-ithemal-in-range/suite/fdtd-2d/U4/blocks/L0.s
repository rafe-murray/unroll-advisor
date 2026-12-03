vpaddd	%xmm1, %xmm0, %xmm17
vpaddd	%xmm2, %xmm0, %xmm18
vpaddd	%xmm3, %xmm0, %xmm19
vcvtdq2pd	%xmm0, %ymm20
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vmovups	%ymm20, -480(%rax,%rcx,8)
vmovups	%ymm17, -448(%rax,%rcx,8)
vmovups	%ymm18, -416(%rax,%rcx,8)
vmovups	%ymm19, -384(%rax,%rcx,8)
vpaddd	%xmm4, %xmm0, %xmm17
vpaddd	%xmm5, %xmm0, %xmm18
vpaddd	%xmm6, %xmm0, %xmm19
vpaddd	%xmm7, %xmm0, %xmm20
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vmovups	%ymm17, -352(%rax,%rcx,8)
vmovups	%ymm18, -320(%rax,%rcx,8)
vmovups	%ymm19, -288(%rax,%rcx,8)
vmovups	%ymm20, -256(%rax,%rcx,8)
vpaddd	%xmm8, %xmm0, %xmm17
vpaddd	%xmm9, %xmm0, %xmm18
vpaddd	%xmm10, %xmm0, %xmm19
vpaddd	%xmm11, %xmm0, %xmm20
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vmovups	%ymm17, -224(%rax,%rcx,8)
vmovups	%ymm18, -192(%rax,%rcx,8)
vmovups	%ymm19, -160(%rax,%rcx,8)
vmovups	%ymm20, -128(%rax,%rcx,8)
cmpq	$508, %rcx
je	LBB0_3
vpaddd	%xmm12, %xmm0, %xmm17
vpaddd	%xmm13, %xmm0, %xmm18
vpaddd	%xmm14, %xmm0, %xmm19
vpaddd	%xmm15, %xmm0, %xmm20
vcvtdq2pd	%xmm17, %ymm17
vcvtdq2pd	%xmm18, %ymm18
vcvtdq2pd	%xmm19, %ymm19
vcvtdq2pd	%xmm20, %ymm20
vmovups	%ymm17, -96(%rax,%rcx,8)
vmovdqu64	%ymm18, -64(%rax,%rcx,8)
vmovdqu64	%ymm19, -32(%rax,%rcx,8)
vmovupd	%ymm20, (%rax,%rcx,8)
vpaddd	%xmm16, %xmm0, %xmm0
addq	$64, %rcx
jmp	LBB0_1
