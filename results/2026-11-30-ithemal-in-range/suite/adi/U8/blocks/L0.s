vpsubq	%ymm3, %ymm2, %ymm5
vpsubq	LCPI0_1(%rip){1to4}, %ymm5, %ymm6
vpsubq	LCPI0_2(%rip){1to4}, %ymm5, %ymm7
vpsubq	LCPI0_3(%rip){1to4}, %ymm5, %ymm8
vcvtuqq2pd	%ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vmovupd	%ymm9, -992(%rax,%rdi,8)
vmovupd	%ymm6, -960(%rax,%rdi,8)
vmovupd	%ymm7, -928(%rax,%rdi,8)
vmovupd	%ymm8, -896(%rax,%rdi,8)
vpsubq	LCPI0_5(%rip){1to4}, %ymm5, %ymm6
vpsubq	LCPI0_6(%rip){1to4}, %ymm5, %ymm7
vpsubq	LCPI0_7(%rip){1to4}, %ymm5, %ymm8
vpsubq	LCPI0_8(%rip){1to4}, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm6, -864(%rax,%rdi,8)
vmovupd	%ymm7, -832(%rax,%rdi,8)
vmovupd	%ymm8, -800(%rax,%rdi,8)
vmovupd	%ymm9, -768(%rax,%rdi,8)
vpsubq	LCPI0_9(%rip){1to4}, %ymm5, %ymm6
vpsubq	%ymm10, %ymm5, %ymm7
vpsubq	%ymm11, %ymm5, %ymm8
vpsubq	%ymm12, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm6, -736(%rax,%rdi,8)
vmovupd	%ymm7, -704(%rax,%rdi,8)
vmovupd	%ymm8, -672(%rax,%rdi,8)
vmovupd	%ymm9, -640(%rax,%rdi,8)
vpsubq	%ymm13, %ymm5, %ymm6
vpsubq	%ymm14, %ymm5, %ymm7
vpsubq	%ymm15, %ymm5, %ymm8
vpsubq	%ymm16, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm6, -608(%rax,%rdi,8)
vmovupd	%ymm7, -576(%rax,%rdi,8)
vmovupd	%ymm8, -544(%rax,%rdi,8)
vmovupd	%ymm9, -512(%rax,%rdi,8)
vpsubq	%ymm17, %ymm5, %ymm6
vpsubq	%ymm18, %ymm5, %ymm7
vpsubq	%ymm19, %ymm5, %ymm8
vpsubq	%ymm20, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vmovupd	%ymm6, -480(%rax,%rdi,8)
vmovupd	%ymm7, -448(%rax,%rdi,8)
vmovupd	%ymm8, -416(%rax,%rdi,8)
vdivpd	%ymm4, %ymm9, %ymm6
vmovupd	%ymm6, -384(%rax,%rdi,8)
vpsubq	%ymm21, %ymm5, %ymm6
vpsubq	%ymm22, %ymm5, %ymm7
vpsubq	%ymm23, %ymm5, %ymm8
vpsubq	%ymm24, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vmovupd	%ymm6, -352(%rax,%rdi,8)
vmovupd	%ymm7, -320(%rax,%rdi,8)
vdivpd	%ymm4, %ymm9, %ymm6
vmovupd	%ymm8, -288(%rax,%rdi,8)
vmovupd	%ymm6, -256(%rax,%rdi,8)
cmpq	$896, %rdi
je	LBB0_4
vpsubq	%ymm27, %ymm5, %ymm6
vpsubq	%ymm28, %ymm5, %ymm7
vpsubq	%ymm29, %ymm5, %ymm8
vpsubq	%ymm30, %ymm5, %ymm9
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm9, %ymm9
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm9, %ymm9
vmovupd	%ymm6, -224(%rax,%rdi,8)
vmovupd	%ymm7, -192(%rax,%rdi,8)
vmovupd	%ymm8, -160(%rax,%rdi,8)
vmovupd	%ymm9, -128(%rax,%rdi,8)
vpsubq	%ymm31, %ymm5, %ymm6
vpsubq	%ymm0, %ymm5, %ymm7
vpsubq	%ymm25, %ymm5, %ymm8
vpsubq	%ymm26, %ymm5, %ymm5
vcvtuqq2pd	%ymm6, %ymm6
vcvtuqq2pd	%ymm7, %ymm7
vcvtuqq2pd	%ymm8, %ymm8
vcvtuqq2pd	%ymm5, %ymm5
vdivpd	%ymm4, %ymm6, %ymm6
vdivpd	%ymm4, %ymm7, %ymm7
vdivpd	%ymm4, %ymm8, %ymm8
vdivpd	%ymm4, %ymm5, %ymm5
vmovupd	%ymm6, -96(%rax,%rdi,8)
vmovupd	%ymm7, -64(%rax,%rdi,8)
vmovupd	%ymm8, -32(%rax,%rdi,8)
vmovupd	%ymm5, (%rax,%rdi,8)
subq	$-128, %rdi
vpaddq	%ymm1, %ymm3, %ymm3
jmp	LBB0_2
