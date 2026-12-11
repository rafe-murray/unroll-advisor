vpaddd	LCPI0_1(%rip){1to4}, %xmm0, %xmm2
vpaddd	LCPI0_2(%rip){1to4}, %xmm0, %xmm3
vpaddd	LCPI0_3(%rip){1to4}, %xmm0, %xmm4
vcvtdq2pd	%xmm0, %ymm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vmovups	%ymm5, -992(%rax,%rcx,8)
vmovups	%ymm2, -960(%rax,%rcx,8)
vmovups	%ymm3, -928(%rax,%rcx,8)
vmovups	%ymm4, -896(%rax,%rcx,8)
vpaddd	LCPI0_4(%rip){1to4}, %xmm0, %xmm2
vpaddd	LCPI0_5(%rip){1to4}, %xmm0, %xmm3
vpaddd	%xmm6, %xmm0, %xmm4
vpaddd	%xmm7, %xmm0, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -864(%rax,%rcx,8)
vmovups	%ymm3, -832(%rax,%rcx,8)
vmovups	%ymm4, -800(%rax,%rcx,8)
vmovups	%ymm5, -768(%rax,%rcx,8)
vpaddd	%xmm0, %xmm8, %xmm2
vpaddd	%xmm0, %xmm9, %xmm3
vpaddd	%xmm0, %xmm10, %xmm4
vpaddd	%xmm0, %xmm11, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -736(%rax,%rcx,8)
vmovups	%ymm3, -704(%rax,%rcx,8)
vmovups	%ymm4, -672(%rax,%rcx,8)
vmovups	%ymm5, -640(%rax,%rcx,8)
vpaddd	%xmm0, %xmm12, %xmm2
vpaddd	%xmm0, %xmm13, %xmm3
vpaddd	%xmm0, %xmm14, %xmm4
vpaddd	%xmm0, %xmm15, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -608(%rax,%rcx,8)
vmovups	%ymm3, -576(%rax,%rcx,8)
vmovups	%ymm4, -544(%rax,%rcx,8)
vmovups	%ymm5, -512(%rax,%rcx,8)
vpaddd	%xmm16, %xmm0, %xmm2
vpaddd	%xmm17, %xmm0, %xmm3
vpaddd	%xmm18, %xmm0, %xmm4
vpaddd	%xmm19, %xmm0, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -480(%rax,%rcx,8)
vmovups	%ymm3, -448(%rax,%rcx,8)
vmovups	%ymm4, -416(%rax,%rcx,8)
vmovups	%ymm5, -384(%rax,%rcx,8)
vpaddd	%xmm20, %xmm0, %xmm2
vpaddd	%xmm21, %xmm0, %xmm3
vpaddd	%xmm22, %xmm0, %xmm4
vpaddd	%xmm23, %xmm0, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -352(%rax,%rcx,8)
vmovups	%ymm3, -320(%rax,%rcx,8)
vmovups	%ymm4, -288(%rax,%rcx,8)
vmovups	%ymm5, -256(%rax,%rcx,8)
vpaddd	%xmm24, %xmm0, %xmm2
vpaddd	%xmm25, %xmm0, %xmm3
vpaddd	%xmm26, %xmm0, %xmm4
vpaddd	%xmm27, %xmm0, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovups	%ymm2, -224(%rax,%rcx,8)
vmovups	%ymm3, -192(%rax,%rcx,8)
vmovups	%ymm4, -160(%rax,%rcx,8)
vmovups	%ymm5, -128(%rax,%rcx,8)
cmpq	$508, %rcx
je	LBB0_3
vpaddd	%xmm28, %xmm0, %xmm2
vpaddd	%xmm29, %xmm0, %xmm3
vpaddd	%xmm30, %xmm0, %xmm4
vpaddd	%xmm31, %xmm0, %xmm5
vcvtdq2pd	%xmm2, %ymm2
vcvtdq2pd	%xmm3, %ymm3
vcvtdq2pd	%xmm4, %ymm4
vcvtdq2pd	%xmm5, %ymm5
vmovupd	%ymm2, -96(%rax,%rcx,8)
vmovups	%ymm3, -64(%rax,%rcx,8)
vmovdqu	%ymm4, -32(%rax,%rcx,8)
vmovups	%ymm5, (%rax,%rcx,8)
vpaddd	%xmm1, %xmm0, %xmm0
subq	$-128, %rcx
jmp	LBB0_1
